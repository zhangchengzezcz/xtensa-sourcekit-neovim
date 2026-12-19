"""Reuse the firmware build's Swift compiler arguments without invoking a build."""
import json
import os
import sys
from pathlib import Path

description_path, target, output_path = map(str, sys.argv[1:])
description = json.loads(Path(description_path).read_text())
entries = []
for name, command in description["swiftCommands"].items():
    if f"-{target}-" not in name:
        continue
    arguments = description["swiftTargetScanArgs"].get(command["moduleName"])
    if not arguments:
        continue
    if "-target" not in arguments or arguments[arguments.index("-target") + 1] != target:
        # SwiftPM can record host-side build tools under a target plan.
        continue
    for filename in command["sources"]:
        entries.append({"directory": os.getcwd(), "file": filename, "arguments": arguments})

if not entries:
    raise SystemExit(f"No Swift compile commands for {target}; run ./build.sh first.")

out = Path(output_path)
data = json.dumps(entries, indent=2) + "\n"
if not out.exists() or out.read_text() != data:
    tmp = out.with_name(f".{out.name}.{os.getpid()}")
    tmp.write_text(data)
    tmp.replace(out)

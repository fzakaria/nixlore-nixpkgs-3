From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cyclopts: 5.7.6 -> 5.10.0
Date: Mon, 28 Dec 2026 05:15:35 +0000
Message-ID: <608267.c8140013015@nixpkgs.nixlore.dev>
In-Reply-To: <608267@nixpkgs.nixlore.dev>
References: <608267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608267#issuecomment-8140013015
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 608267`
Commit: `b0ff7be4007cc1502f49d5458dcb144710395a02`

---
### `x86_64-linux`

  ❌ 10 packages failed to build:

- ark-pixel-font
- ha-mcp (python314Packages.ha-mcp)
- home-assistant-custom-components.ha_mcp_tools
- mcp-nixos
- mcp-clickhouse
- past-time
- prefect (python314Packages.prefect)
- pdf-mcp
- powerview
- hindsight-api-slim

  ✅ 11 packages built:

- connect-box (python314Packages.connect-box3)
- ghcherry
- python314Packages.cyclopts
- bambuddy
- python314Packages.emerge
- python314Packages.emsutil
- python314Packages.pyvista
- python314Packages.emmiai-noether
- python314Packages.fast-simplification
- python314Packages.gstools
- python314Packages.pykrige

---

Error logs: `x86_64-linux`

ha-mcp
<pre>=========================== short test summary info ============================
SKIPPED [72] tests/src/unit/_js_harness.py:90: node not installed — install Node.js to run JS behaviour tests
SKIPPED [3] tests/src/unit/test_astro_setup_wizard_platforms.py:70: node not installed — install Node.js to run JS behaviour tests
SKIPPED [1] tests/src/unit/test_astro_setup_wizard_platforms.py:92: node not installed — install Node.js to run JS behaviour tests
SKIPPED [1] tests/src/unit/test_astro_setup_wizard_platforms.py:103: node not installed — install Node.js to run JS behaviour tests
SKIPPED [4] tests/src/unit/test_astro_setup_wizard_platforms.py:114: node not installed — install Node.js to run JS behaviour tests
SKIPPED [1] tests/src/unit/test_astro_setup_wizard_platforms.py:135: node not installed — install Node.js to run JS behaviour tests
SKIPPED [1] tests/src/unit/test_astro_setup_wizard_platforms.py:160: node not installed — install Node.js to run JS behaviour tests
ERROR tests/src/unit/test_component_ws_search.py::TestEntityJoins::test_domain_filter_applies_to_entities - AttributeError: &#x27;_CommandSurface&#x27; object has no attribute &#x27;_resolve_registr...
ERROR tests/src/unit/test_component_ws_search.py::TestEntityJoins::test_state_filter - AttributeError: &#x27;_CommandSurface&#x27; object has no attribute &#x27;_resolve_registr...
ERROR tests/src/unit/test_component_ws_search.py::TestEntityJoins::test_area_filter_by_name_or_id - AttributeError: &#x27;_CommandSurface&#x27; object has no attribute &#x27;_resolve_registr...
ERROR tests/src/unit/test_component_helpers_list.py::TestHelpersList::test_listing_reports_stored_config_not_runtime_state - AttributeError: &#x27;_CommandSurface&#x27; object has no attribute &#x27;_resolve_registr...
ERROR tests/src/unit/test_component_helpers_list.py::TestHelpersList::test_rename_shows_current_values_issue_1794 - AttributeError: &#x27;_CommandSurface&#x27; object has no attribute &#x27;_resolve_registr...
ERROR tests/src/unit/test_component_helpers_list.py::TestHelpersList::test_helper_without_state_is_still_listed - AttributeError: &#x27;_CommandSurface&#x27; object has no attribute &#x27;_resolve_registr...
ERROR tests/src/unit/test_component_automation_client.py::TestCrossSeam::test_server_sends_the_command_the_component_registers - AttributeError: &#x27;_CommandSurface&#x27; object has no attribute &#x27;_resolve_registr...
ERROR tests/src/unit/test_component_automation_config.py::test_command_registered_and_advertised - AttributeError: &#x27;_CommandSurface&#x27; object has no attribute &#x27;_resolve_registr...
ERROR tests/src/unit/test_component_automation_config.py::test_command_is_admin_gated - AttributeError: &#x27;_CommandSurface&#x27; object has no attribute &#x27;_resolve_registr...
!!!!!!!!!!!!!!!!!!!!!!!!!! stopping after 9 failures !!!!!!!!!!!!!!!!!!!!!!!!!!!
!!!!!!!!!!!! xdist.dsession.Interrupted: stopping after 3 failures !!!!!!!!!!!!!
============ 2905 passed, 83 skipped, 9 errors in 152.65s (0:02:32) ============</pre>

past-time
<pre>shrinking RPATHs of ELF executables and libraries in /nix/store/bfv97bzcydjsi0dlvg4wwyn8iqwaa45q-past-time-0.4.0
checking for references to /build/ in /nix/store/bfv97bzcydjsi0dlvg4wwyn8iqwaa45q-past-time-0.4.0...
patching script interpreter paths in /nix/store/bfv97bzcydjsi0dlvg4wwyn8iqwaa45q-past-time-0.4.0
stripping (with command strip and flags -S -p) in /nix/store/bfv97bzcydjsi0dlvg4wwyn8iqwaa45q-past-time-0.4.0/lib /nix/store/bfv97bzcydjsi0dlvg4wwyn8iqwaa45q-past-time-0.4.0/bin
Rewriting #!/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11/bin/python3.14 to #!/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11
wrapping `/nix/store/bfv97bzcydjsi0dlvg4wwyn8iqwaa45q-past-time-0.4.0/bin/past-time&#x27;...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: past_time
Running phase: pythonMetadataCheckPhase
Executing pythonMetadataCheckPhase
The &#x27;past-time&#x27; derivation has version &#x27;0.4.0&#x27; but .dist-info/METADATA specifies version &#x27;0.3.2&#x27;.
This usually means that the wrong version is hardcoded in pyproject.toml or setup.{py,cfg}.
Use the pyprojectVersionPatchHook or patch the version manually so that the project metadata matches the derivation&#x27;s version.</pre>

prefect
<pre>no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
[ERROR   ] versioningit: NotVCSError: /build/source is not in a Git repository
Successfully built prefect-3.9.5-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/prefect-3.9.5...OK
Repacking wheel as ./prefect-3.9.5-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for prefect-3.9.5-py3-none-any.whl
  - fastapi&lt;0.151,&gt;=0.139.0 not satisfied by version 0.162.0
  - python-dateutil&lt;3.0.0,&gt;=2.8.2 not satisfied by version 4.0.0</pre>

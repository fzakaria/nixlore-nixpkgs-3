From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gherkin-official: 43.1.1 -> 43.1.2
Date: Sat, 26 Dec 2026 03:13:24 +0000
Message-ID: <607372.c8083245268@nixpkgs.nixlore.dev>
In-Reply-To: <607372@nixpkgs.nixlore.dev>
References: <607372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607372#issuecomment-8083245268
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 607372`
Commit: `d566770a30cfe9993cc8db2447dc6713e02d3375`

---
### `x86_64-linux`

  ❌ 14 packages failed to build:

- aider-chat-with-bedrock
- adscan
- aider-chat-with-playwright
- aider-chat-with-help
- aider-chat-with-browser
- boofuzz
- jrnl
- aider-chat-full
- lasuite-docs
- python314Packages.jupysql
- tftui
- lasuite-drive
- vectorcode
- vimPlugins.vectorcode-nvim

  ✅ 16 packages built:

- aider-chat
- beancount-share
- gnome-frog
- python314Packages.beancount-plugin-utils
- python314Packages.elastic-apm
- python314Packages.gherkin-official
- humanbound
- python314Packages.jupysql-plugin
- python314Packages.ploomber-core
- python314Packages.posthog
- python314Packages.pytest-bdd
- python314Packages.openshift
- python315Packages.gherkin-official
- python315Packages.pytest-bdd
- python315Packages.beancount-plugin-utils
- lasuite-meet

---

Error logs: `x86_64-linux`

aider-chat-with-bedrock
<pre>/nix/store/n0zz6bidvqkpimndrqw6613i65qb9yjl-aider-chat-bedrock-0.86.1/lib/python3.14/site-packages/aider/coders/base_coder.py: interpreter directive changed from &quot;#!/usr/bin/env python&quot; to &quot;/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11/bin/python&quot;
stripping (with command strip and flags -S -p) in /nix/store/n0zz6bidvqkpimndrqw6613i65qb9yjl-aider-chat-bedrock-0.86.1/lib /nix/store/n0zz6bidvqkpimndrqw6613i65qb9yjl-aider-chat-bedrock-0.86.1/bin
Rewriting #!/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11/bin/python3.14 to #!/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11
wrapping `/nix/store/n0zz6bidvqkpimndrqw6613i65qb9yjl-aider-chat-bedrock-0.86.1/bin/aider&#x27;...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
setting known thread variables to default: 1
 OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 BLIS_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 NUMBA_NUM_THREADS=1 NUMEXPR_NUM_THREADS=1
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Running phase: pythonMetadataCheckPhase
Executing pythonMetadataCheckPhase
No package metadata was found for aider-chat-bedrock
This usually means that the derivation&#x27;s pname does not correspond to the project name, as found on PyPI, in pyproject.toml, or in setup.{py,cfg}.
Use the normalized name for the derivation&#x27;s pname and its attribute name in python3Packages.
See https://packaging.python.org/en/latest/specifications/name-normalization/.</pre>

aider-chat-with-playwright
<pre>/nix/store/31vl3lgl3ihvpfprpn8g20fnx7263r4v-aider-chat-playwright-0.86.1/lib/python3.14/site-packages/aider/coders/search_replace.py: interpreter directive changed from &quot;#!/usr/bin/env python&quot; to &quot;/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11/bin/python&quot;
stripping (with command strip and flags -S -p) in /nix/store/31vl3lgl3ihvpfprpn8g20fnx7263r4v-aider-chat-playwright-0.86.1/lib /nix/store/31vl3lgl3ihvpfprpn8g20fnx7263r4v-aider-chat-playwright-0.86.1/bin
Rewriting #!/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11/bin/python3.14 to #!/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11
wrapping `/nix/store/31vl3lgl3ihvpfprpn8g20fnx7263r4v-aider-chat-playwright-0.86.1/bin/aider&#x27;...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
setting known thread variables to default: 1
 OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 BLIS_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 NUMBA_NUM_THREADS=1 NUMEXPR_NUM_THREADS=1
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Running phase: pythonMetadataCheckPhase
Executing pythonMetadataCheckPhase
No package metadata was found for aider-chat-playwright
This usually means that the derivation&#x27;s pname does not correspond to the project name, as found on PyPI, in pyproject.toml, or in setup.{py,cfg}.
Use the normalized name for the derivation&#x27;s pname and its attribute name in python3Packages.
See https://packaging.python.org/en/latest/specifications/name-normalization/.</pre>

aider-chat-with-help
<pre>/nix/store/c4z9mc29gbhdjckb17jcd2jzgyx9qn7m-aider-chat-help-0.86.1/lib/python3.14/site-packages/aider/coders/base_coder.py: interpreter directive changed from &quot;#!/usr/bin/env python&quot; to &quot;/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11/bin/python&quot;
stripping (with command strip and flags -S -p) in /nix/store/c4z9mc29gbhdjckb17jcd2jzgyx9qn7m-aider-chat-help-0.86.1/lib /nix/store/c4z9mc29gbhdjckb17jcd2jzgyx9qn7m-aider-chat-help-0.86.1/bin
Rewriting #!/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11/bin/python3.14 to #!/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11
wrapping `/nix/store/c4z9mc29gbhdjckb17jcd2jzgyx9qn7m-aider-chat-help-0.86.1/bin/aider&#x27;...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
setting known thread variables to default: 1
 OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 BLIS_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 NUMBA_NUM_THREADS=1 NUMEXPR_NUM_THREADS=1
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Running phase: pythonMetadataCheckPhase
Executing pythonMetadataCheckPhase
No package metadata was found for aider-chat-help
This usually means that the derivation&#x27;s pname does not correspond to the project name, as found on PyPI, in pyproject.toml, or in setup.{py,cfg}.
Use the normalized name for the derivation&#x27;s pname and its attribute name in python3Packages.
See https://packaging.python.org/en/latest/specifications/name-normalization/.</pre>

aider-chat-with-browser
<pre>/nix/store/vlikzxllfxw7nwq4brqdh4h7yqmblyw0-aider-chat-browser-0.86.1/lib/python3.14/site-packages/aider/coders/base_coder.py: interpreter directive changed from &quot;#!/usr/bin/env python&quot; to &quot;/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11/bin/python&quot;
stripping (with command strip and flags -S -p) in /nix/store/vlikzxllfxw7nwq4brqdh4h7yqmblyw0-aider-chat-browser-0.86.1/lib /nix/store/vlikzxllfxw7nwq4brqdh4h7yqmblyw0-aider-chat-browser-0.86.1/bin
Rewriting #!/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11/bin/python3.14 to #!/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11
wrapping `/nix/store/vlikzxllfxw7nwq4brqdh4h7yqmblyw0-aider-chat-browser-0.86.1/bin/aider&#x27;...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
setting known thread variables to default: 1
 OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 BLIS_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 NUMBA_NUM_THREADS=1 NUMEXPR_NUM_THREADS=1
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Running phase: pythonMetadataCheckPhase
Executing pythonMetadataCheckPhase
No package metadata was found for aider-chat-browser
This usually means that the derivation&#x27;s pname does not correspond to the project name, as found on PyPI, in pyproject.toml, or in setup.{py,cfg}.
Use the normalized name for the derivation&#x27;s pname and its attribute name in python3Packages.
See https://packaging.python.org/en/latest/specifications/name-normalization/.</pre>

boofuzz
<pre>    if not isinstance(default_value, ByteString):

unit_tests/test_bytes.py::TestBytes::test_mutations
unit_tests/test_bytes.py::TestBytes::test_mutations_max_len
unit_tests/test_bytes.py::TestBytes::test_mutations_size
unit_tests/test_primitives.py::TestPrimitives::test_bytes
unit_tests/test_primitives.py::TestPrimitives::test_bytes
unit_tests/test_primitives.py::TestPrimitives::test_bytes
unit_tests/test_primitives.py::TestPrimitives::test_bytes
  /build/source/boofuzz/primitives/bytes.py:135: DeprecationWarning: &#x27;collections.abc.ByteString&#x27; is deprecated and slated for removal in Python 3.17
    if not isinstance(padding, ByteString):

unit_tests/test_fuzz_logger_csv.py: 46 warnings
  /build/source/boofuzz/fuzz_logger_csv.py:24: DeprecationWarning: datetime.datetime.utcnow() is deprecated and scheduled for removal in a future version. Use timezone-aware objects to represent datetimes in UTC: datetime.datetime.now(datetime.UTC).
    s = datetime.datetime.utcnow().isoformat()

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED unit_tests/test_helpers_udp_checksum.py::test_max_length__1_1 - pytest_bdd.exceptions.StepDefinitionNotFoundError: Step definition is not f...
===== 1 failed, 183 passed, 2 skipped, 18 deselected, 60 warnings in 1.57s =====</pre>

jrnl
<pre>Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built jrnl-4.6-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/jrnl-4.6...OK
Repacking wheel as ./jrnl-4.6-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for jrnl-4.6-py3-none-any.whl
  - python-dateutil&lt;3.0,&gt;=2.8 not satisfied by version 4.0.0</pre>

aider-chat-full
<pre>/nix/store/mqygkxr3b1f7hnm3qrwh72aqxdw1bd2g-aider-chat-playwright-browser-help-bedrock-0.86.1/lib/python3.14/site-packages/aider/coders/search_replace.py: interpreter directive changed from &quot;#!/usr/bin/env python&quot; to &quot;/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11/bin/python&quot;
stripping (with command strip and flags -S -p) in /nix/store/mqygkxr3b1f7hnm3qrwh72aqxdw1bd2g-aider-chat-playwright-browser-help-bedrock-0.86.1/lib /nix/store/mqygkxr3b1f7hnm3qrwh72aqxdw1bd2g-aider-chat-playwright-browser-help-bedrock-0.86.1/bin
Rewriting #!/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11/bin/python3.14 to #!/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11
wrapping `/nix/store/mqygkxr3b1f7hnm3qrwh72aqxdw1bd2g-aider-chat-playwright-browser-help-bedrock-0.86.1/bin/aider&#x27;...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
setting known thread variables to default: 1
 OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 BLIS_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 NUMBA_NUM_THREADS=1 NUMEXPR_NUM_THREADS=1
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Running phase: pythonMetadataCheckPhase
Executing pythonMetadataCheckPhase
No package metadata was found for aider-chat-playwright-browser-help-bedrock
This usually means that the derivation&#x27;s pname does not correspond to the project name, as found on PyPI, in pyproject.toml, or in setup.{py,cfg}.
Use the normalized name for the derivation&#x27;s pname and its attribute name in python3Packages.
See https://packaging.python.org/en/latest/specifications/name-normalization/.</pre>

lasuite-docs
<pre>stripping (with command strip and flags -S -p) in /nix/store/a0xnnvycmvjs0m2m1z384lb2cjr6yc8i-lasuite-docs-6.2.0/lib /nix/store/a0xnnvycmvjs0m2m1z384lb2cjr6yc8i-lasuite-docs-6.2.0/bin
Rewriting #! /nix/store/q76h188d5hfmxkqxkavljz0vl482sq7p-bash-5.3p20/bin/bash -e to #!/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11
Rewriting #! /nix/store/q76h188d5hfmxkqxkavljz0vl482sq7p-bash-5.3p20/bin/bash -e to #!/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11
Rewriting #! /nix/store/q76h188d5hfmxkqxkavljz0vl482sq7p-bash-5.3p20/bin/bash -e to #!/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11
Rewriting #!/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11/bin/python to #!/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11
wrapping `/nix/store/a0xnnvycmvjs0m2m1z384lb2cjr6yc8i-lasuite-docs-6.2.0/bin/.manage.py&#x27;...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Running phase: pythonMetadataCheckPhase
Executing pythonMetadataCheckPhase
No package metadata was found for lasuite-docs
This usually means that the derivation&#x27;s pname does not correspond to the project name, as found on PyPI, in pyproject.toml, or in setup.{py,cfg}.
Use the normalized name for the derivation&#x27;s pname and its attribute name in python3Packages.
See https://packaging.python.org/en/latest/specifications/name-normalization/.</pre>

python314Packages.jupysql
<pre>
src/tests/test_util.py::test_no_errors_with_stored_query[boxplot]
  /nix/store/vqm9hmcs412i6gzx81jmmm48cbql6ssm-python3.14-jupysql-0.11.1/lib/python3.14/site-packages/sql/plot.py:240: MatplotlibDeprecationWarning: vert: bool was deprecated in Matplotlib 3.11 and will be removed in 3.13. Use orientation: {&#x27;vertical&#x27;, &#x27;horizontal&#x27;} instead.
    ax.bxp(stats, vert=vert)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED src/tests/test_connection.py::test_password_isnt_displayed - IPython.core.error.UsageError: No module named &#x27;psycopg&#x27;
FAILED src/tests/test_connection.py::test_connection_name - IPython.core.error.UsageError: No module named &#x27;psycopg&#x27;
FAILED src/tests/test_connection.py::test_error_when_missing_driver[postgresql://-psycopg2-psycopg2] - assert &#x27;run this in your notebook: %pip install psycopg2&#x27; in &quot;No module nam...
FAILED src/tests/test_connection.py::test_properties - IPython.core.error.UsageError: No module named &#x27;psycopg&#x27;
FAILED src/tests/test_connection.py::test_password_in_feedback_when_connecting_to_new_connection[None-postgresql://user:***@somedomain.com/db] - IPython.core.error.UsageError: No module named &#x27;psycopg&#x27;
FAILED src/tests/test_connection.py::test_password_in_feedback_when_connecting_to_new_connection[alias-alias] - IPython.core.error.UsageError: No module named &#x27;psycopg&#x27;
FAILED src/tests/test_connection.py::test_password_in_feedback_when_connecting_and_switching_connection[None-postgresql://user:***@somedomain.com/db] - IPython.core.error.UsageError: No module named &#x27;psycopg&#x27;
FAILED src/tests/test_connection.py::test_password_in_feedback_when_connecting_and_switching_connection[alias-alias] - IPython.core.error.UsageError: No module named &#x27;psycopg&#x27;
===== 8 failed, 617 passed, 20 deselected, 5 xfailed, 7 warnings in 39.04s =====
Closing duckdb://
Closing sqlite://
Closing DuckDBPyConnection
Closing Connection</pre>

tftui
<pre>checking for references to /build/ in /nix/store/x5y964ay3h72kwlb6s9fhs3ls6jmgm2k-tftui-0.13.5...
patching script interpreter paths in /nix/store/x5y964ay3h72kwlb6s9fhs3ls6jmgm2k-tftui-0.13.5
stripping (with command strip and flags -S -p) in /nix/store/x5y964ay3h72kwlb6s9fhs3ls6jmgm2k-tftui-0.13.5/lib /nix/store/x5y964ay3h72kwlb6s9fhs3ls6jmgm2k-tftui-0.13.5/bin
Rewriting #!/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11/bin/python3.14 to #!/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11
wrapping `/nix/store/x5y964ay3h72kwlb6s9fhs3ls6jmgm2k-tftui-0.13.5/bin/.tftui-wrapped&#x27;...
Rewriting #! /nix/store/q76h188d5hfmxkqxkavljz0vl482sq7p-bash-5.3p20/bin/bash -e to #!/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: tftui
Running phase: pythonMetadataCheckPhase
Executing pythonMetadataCheckPhase
The &#x27;tftui&#x27; derivation has version &#x27;0.13.5&#x27; but .dist-info/METADATA specifies version &#x27;0.13.4&#x27;.
This usually means that the wrong version is hardcoded in pyproject.toml or setup.{py,cfg}.
Use the pyprojectVersionPatchHook or patch the version manually so that the project metadata matches the derivation&#x27;s version.</pre>

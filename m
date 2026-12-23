From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.shiny: 1.9.0 -> 1.11.0
Date: Wed, 23 Dec 2026 06:13:24 +0000
Message-ID: <604849.c7981871071@nixpkgs.nixlore.dev>
In-Reply-To: <604849@nixpkgs.nixlore.dev>
References: <604849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604849#issuecomment-7981871071
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 604849`
Commit: `02ea238010c08f4b62d0b641b4ce22e639dd0d7d`

---
### `x86_64-linux`

  ❌ 35 packages failed to build:

- aider-chat-with-bedrock
- aider-chat-with-browser
- aider-chat-with-playwright
- aider-chat-full
- aider-chat-with-help
- adscan
- headroom
- mlflow-server
- python314Packages.daft
- python314Packages.databricks-sdk
- lasuite-drive
- python314Packages.langchain-aws
- python314Packages.langchain-classic
- python314Packages.langchain-community
- python314Packages.langchain-deepseek
- python314Packages.langchain-chroma
- python314Packages.langchain-mongodb
- python314Packages.langchain-openai
- python314Packages.langchain-sail
- python314Packages.langchain-xai
- python314Packages.langgraph-checkpoint-mongodb
- python314Packages.langgraph-store-mongodb
- python314Packages.mlflow
- python314Packages.mlflow-skinny
- python314Packages.mlflow-tracing
- python314Packages.jupysql
- python314Packages.langchain-fireworks
- python314Packages.sagemaker-mlflow
- tftui
- python314Packages.mmengine
- python314Packages.mmcv
- lasuite-docs
- open-webui
- vectorcode
- vimPlugins.vectorcode-nvim

  ✅ 32 packages built:

- aider-chat
- langgraph-cli (python314Packages.langgraph-cli)
- gnome-frog
- humanbound
- python314Packages.great-tables
- lasuite-meet
- python314Packages.langchain
- python314Packages.langchain-anthropic
- python314Packages.langchain-azure-dynamic-sessions
- python314Packages.jupysql-plugin
- python314Packages.langchain-core
- python314Packages.langchain-google-genai
- python314Packages.langchain-groq
- python314Packages.langchain-huggingface
- python314Packages.langchain-mistralai
- python314Packages.langchain-ollama
- python314Packages.langchain-perplexity
- python314Packages.langchain-tests
- python314Packages.langchain-text-splitters
- python314Packages.langgraph
- python314Packages.langgraph-checkpoint
- python314Packages.langgraph-checkpoint-postgres
- python314Packages.langgraph-checkpoint-sqlite
- python314Packages.langgraph-prebuilt
- python314Packages.langgraph-runtime-inmem
- python314Packages.langgraph-sdk
- python314Packages.langsmith
- python314Packages.nemo-relay
- python314Packages.ploomber-core
- python314Packages.posthog
- python314Packages.shiny
- python314Packages.sphinx-llm

---

Error logs: `x86_64-linux`

aider-chat-with-bedrock
<pre>/nix/store/0n3jfpy5fq76jrkx2fzmjxhlxk6r9426-aider-chat-bedrock-0.86.1/lib/python3.14/site-packages/aider/coders/base_coder.py: interpreter directive changed from &quot;#!/usr/bin/env python&quot; to &quot;/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11/bin/python&quot;
stripping (with command strip and flags -S -p) in /nix/store/0n3jfpy5fq76jrkx2fzmjxhlxk6r9426-aider-chat-bedrock-0.86.1/lib /nix/store/0n3jfpy5fq76jrkx2fzmjxhlxk6r9426-aider-chat-bedrock-0.86.1/bin
Rewriting #!/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11/bin/python3.14 to #!/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11
wrapping `/nix/store/0n3jfpy5fq76jrkx2fzmjxhlxk6r9426-aider-chat-bedrock-0.86.1/bin/aider&#x27;...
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

aider-chat-with-browser
<pre>/nix/store/m7cn1vbd35w62s8757mbwa5fa6lxil6n-aider-chat-browser-0.86.1/lib/python3.14/site-packages/aider/coders/search_replace.py: interpreter directive changed from &quot;#!/usr/bin/env python&quot; to &quot;/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11/bin/python&quot;
stripping (with command strip and flags -S -p) in /nix/store/m7cn1vbd35w62s8757mbwa5fa6lxil6n-aider-chat-browser-0.86.1/lib /nix/store/m7cn1vbd35w62s8757mbwa5fa6lxil6n-aider-chat-browser-0.86.1/bin
Rewriting #!/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11/bin/python3.14 to #!/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11
wrapping `/nix/store/m7cn1vbd35w62s8757mbwa5fa6lxil6n-aider-chat-browser-0.86.1/bin/aider&#x27;...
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

aider-chat-with-playwright
<pre>/nix/store/1h0bx4c64wnv07a4n6jjdz0bfcdjczw6-aider-chat-playwright-0.86.1/lib/python3.14/site-packages/aider/coders/base_coder.py: interpreter directive changed from &quot;#!/usr/bin/env python&quot; to &quot;/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11/bin/python&quot;
stripping (with command strip and flags -S -p) in /nix/store/1h0bx4c64wnv07a4n6jjdz0bfcdjczw6-aider-chat-playwright-0.86.1/lib /nix/store/1h0bx4c64wnv07a4n6jjdz0bfcdjczw6-aider-chat-playwright-0.86.1/bin
Rewriting #!/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11/bin/python3.14 to #!/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11
wrapping `/nix/store/1h0bx4c64wnv07a4n6jjdz0bfcdjczw6-aider-chat-playwright-0.86.1/bin/aider&#x27;...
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

aider-chat-full
<pre>/nix/store/bfkab1yvpiq74hhaja4pvcwyqyy9q7wy-aider-chat-playwright-browser-help-bedrock-0.86.1/lib/python3.14/site-packages/aider/coders/base_coder.py: interpreter directive changed from &quot;#!/usr/bin/env python&quot; to &quot;/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11/bin/python&quot;
stripping (with command strip and flags -S -p) in /nix/store/bfkab1yvpiq74hhaja4pvcwyqyy9q7wy-aider-chat-playwright-browser-help-bedrock-0.86.1/lib /nix/store/bfkab1yvpiq74hhaja4pvcwyqyy9q7wy-aider-chat-playwright-browser-help-bedrock-0.86.1/bin
Rewriting #!/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11/bin/python3.14 to #!/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11
wrapping `/nix/store/bfkab1yvpiq74hhaja4pvcwyqyy9q7wy-aider-chat-playwright-browser-help-bedrock-0.86.1/bin/aider&#x27;...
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

aider-chat-with-help
<pre>/nix/store/s28flsp0cdiaskys9rsg7510rxf8vs2a-aider-chat-help-0.86.1/lib/python3.14/site-packages/aider/coders/base_coder.py: interpreter directive changed from &quot;#!/usr/bin/env python&quot; to &quot;/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11/bin/python&quot;
stripping (with command strip and flags -S -p) in /nix/store/s28flsp0cdiaskys9rsg7510rxf8vs2a-aider-chat-help-0.86.1/lib /nix/store/s28flsp0cdiaskys9rsg7510rxf8vs2a-aider-chat-help-0.86.1/bin
Rewriting #!/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11/bin/python3.14 to #!/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11
wrapping `/nix/store/s28flsp0cdiaskys9rsg7510rxf8vs2a-aider-chat-help-0.86.1/bin/aider&#x27;...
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

headroom
<pre>Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
Executing versionCheckPhase
Successfully managed to find version 0.46.0 in the output of the command /nix/store/in8sxqwgplja6mrpli64xjrydfshm1fh-headroom-0.46.0/bin/headroom --version
headroom, version 0.46.0
Finished versionCheckPhase
setting known thread variables to default: 1
 OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 BLIS_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 NUMBA_NUM_THREADS=1 NUMEXPR_NUM_THREADS=1
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: headroom
Running phase: pythonMetadataCheckPhase
Executing pythonMetadataCheckPhase
No package metadata was found for headroom
This usually means that the derivation&#x27;s pname does not correspond to the project name, as found on PyPI, in pyproject.toml, or in setup.{py,cfg}.
Use the normalized name for the derivation&#x27;s pname and its attribute name in python3Packages.
See https://packaging.python.org/en/latest/specifications/name-normalization/.</pre>

python314Packages.langchain-openai
<pre>------------------------------------------------------------------------------------ benchmark: 3 tests ------------------------------------------------------------------------------------
Name (time in ms)          Min                 Max                Mean             StdDev              Median                IQR            Outliers       OPS            Rounds  Iterations
--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
test_init_time          4.1493 (1.0)       14.2896 (1.60)       5.4092 (1.12)      1.8380 (2.63)       4.6490 (1.00)      0.9329 (2.06)        25;27  184.8706 (0.89)        177           1
test_init_time          4.1746 (1.01)       8.9338 (1.0)        4.8214 (1.0)       0.6983 (1.0)        4.6327 (1.0)       0.4523 (1.0)         15;13  207.4066 (1.0)         216           1
test_init_time        348.2807 (83.94)    450.6398 (50.44)    390.8630 (81.07)    43.3359 (62.06)    382.6964 (82.61)    73.2373 (161.92)        1;0    2.5584 (0.01)          5           1
--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

Legend:
  Outliers: 1 Standard Deviation from Mean; 1.5 IQR (InterQuartile Range) from 1st Quartile and 3rd Quartile.
  OPS: Operations Per Second, computed as 1 / Mean
============================= slowest 5 durations ==============================
2.78s call     tests/unit_tests/chat_models/test_azure_standard.py::TestOpenAIStandard::test_init_time
1.05s call     tests/unit_tests/chat_models/test_base_standard.py::TestOpenAIStandard::test_init_time
0.98s call     tests/unit_tests/chat_models/test_responses_standard.py::TestOpenAIResponses::test_init_time
0.30s call     tests/unit_tests/chat_models/test_stream_chunk_timeout.py::test_stream_sync_not_wrapped_by_chunk_timeout
0.19s call     tests/unit_tests/chat_models/test_base.py::test_openai_stream
=========================== short test summary info ============================
FAILED tests/unit_tests/chat_models/test_base.py::test_openai_client_caching - TypeError: Invalid timeout: expected a number, `None`, a tuple or `httpx2.T...
= 1 failed, 805 passed, 27 deselected, 4 xfailed, 1 xpassed, 9 warnings in 18.65s =</pre>

python314Packages.jupysql
<pre>
src/tests/test_util.py::test_no_errors_with_stored_query[boxplot]
  /nix/store/g0fgipa57j6wd4z3sgkxpzyzha4yqrra-python3.14-jupysql-0.11.1/lib/python3.14/site-packages/sql/plot.py:240: MatplotlibDeprecationWarning: vert: bool was deprecated in Matplotlib 3.11 and will be removed in 3.13. Use orientation: {&#x27;vertical&#x27;, &#x27;horizontal&#x27;} instead.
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
===== 8 failed, 617 passed, 20 deselected, 5 xfailed, 7 warnings in 29.33s =====
Closing duckdb://
Closing sqlite://
Closing DuckDBPyConnection
Closing Connection</pre>

tftui
<pre>checking for references to /build/ in /nix/store/ac52gypmdzmpciwrdvghcfyadgaqnv21-tftui-0.13.5...
patching script interpreter paths in /nix/store/ac52gypmdzmpciwrdvghcfyadgaqnv21-tftui-0.13.5
stripping (with command strip and flags -S -p) in /nix/store/ac52gypmdzmpciwrdvghcfyadgaqnv21-tftui-0.13.5/lib /nix/store/ac52gypmdzmpciwrdvghcfyadgaqnv21-tftui-0.13.5/bin
Rewriting #!/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11/bin/python3.14 to #!/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11
wrapping `/nix/store/ac52gypmdzmpciwrdvghcfyadgaqnv21-tftui-0.13.5/bin/.tftui-wrapped&#x27;...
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

lasuite-docs
<pre>stripping (with command strip and flags -S -p) in /nix/store/w6ll8vzxz6bv76ppbgyrqb3qwvv7r9jm-lasuite-docs-6.1.1/lib /nix/store/w6ll8vzxz6bv76ppbgyrqb3qwvv7r9jm-lasuite-docs-6.1.1/bin
Rewriting #! /nix/store/q76h188d5hfmxkqxkavljz0vl482sq7p-bash-5.3p20/bin/bash -e to #!/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11
Rewriting #!/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11/bin/python to #!/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11
wrapping `/nix/store/w6ll8vzxz6bv76ppbgyrqb3qwvv7r9jm-lasuite-docs-6.1.1/bin/.manage.py&#x27;...
Rewriting #! /nix/store/q76h188d5hfmxkqxkavljz0vl482sq7p-bash-5.3p20/bin/bash -e to #!/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11
Rewriting #! /nix/store/q76h188d5hfmxkqxkavljz0vl482sq7p-bash-5.3p20/bin/bash -e to #!/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11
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

From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] python3Packages.{langchain,langgraph,langsmith}: update and fixes
Date: Tue, 29 Dec 2026 20:58:05 +0000
Message-ID: <606194.c8199663752@nixpkgs.nixlore.dev>
In-Reply-To: <606194@nixpkgs.nixlore.dev>
References: <606194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606194#issuecomment-8199663752
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229205805.soRDR3aat6Hxt42CGuiTfksf_d0HsbLjW1bc6r39E5k@z>

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 606194`
Commit: `cec0dfabcdca0e4daf35fcdde0c3b26dc970091b`

---
### `x86_64-linux`

  ❌ 14 packages failed to build:

- headroom
- aider-chat-with-bedrock
- aider-chat-full
- lasuite-drive
- aider-chat-with-playwright
- python314Packages.jupysql
- aider-chat-with-help
- aider-chat-with-browser
- python314Packages.shiny
- tftui
- python314Packages.great-tables
- python314Packages.mmengine
- python314Packages.mmcv
- python314Packages.nemo-relay

  ✅ 54 packages built:

- adscan
- aider-chat
- gnome-frog
- langgraph-cli (python314Packages.langgraph-cli)
- python314Packages.langchain
- python314Packages.langchain-anthropic
- python314Packages.langchain-azure-dynamic-sessions
- python314Packages.langchain-core
- python314Packages.langchain-fireworks
- python314Packages.langchain-google-genai
- python314Packages.langchain-groq
- python314Packages.langchain-huggingface
- python314Packages.langchain-mistralai
- python314Packages.jupysql-plugin
- python314Packages.langchain-ollama
- python314Packages.langchain-openai
- python314Packages.langchain-perplexity
- python314Packages.langchain-protocol
- humanbound
- python314Packages.langchain-aws
- python314Packages.langchain-text-splitters
- python314Packages.langchain-xai
- python314Packages.langgraph
- python314Packages.langgraph-checkpoint
- python314Packages.langchain-tests
- python314Packages.langgraph-checkpoint-postgres
- python314Packages.langgraph-checkpoint-sqlite
- python314Packages.langgraph-prebuilt
- python314Packages.langgraph-runtime-inmem
- python314Packages.langgraph-sdk
- python314Packages.langchain-deepseek
- lasuite-docs
- python314Packages.langchain-chroma
- lasuite-meet
- python314Packages.ploomber-core
- python314Packages.sphinx-llm
- python314Packages.databricks-sdk
- python315Packages.langchain-protocol
- python314Packages.posthog
- python314Packages.mlflow-skinny
- vectorcode
- python314Packages.langchain-classic
- python314Packages.langchain-community
- python314Packages.langsmith
- vimPlugins.vectorcode-nvim
- python314Packages.langchain-sail
- python314Packages.mlflow-tracing
- python314Packages.sagemaker-mlflow
- python314Packages.daft
- python314Packages.mlflow
- python314Packages.langchain-mongodb
- python314Packages.langgraph-checkpoint-mongodb
- mlflow-server
- python314Packages.langgraph-store-mongodb

---
### `aarch64-linux`

  ❌ 13 packages failed to build:

- aider-chat-full
- python314Packages.great-tables
- python314Packages.jupysql
- aider-chat-with-browser
- aider-chat-with-bedrock
- aider-chat-with-playwright
- aider-chat-with-help
- lasuite-drive
- tftui
- python314Packages.shiny
- python314Packages.nemo-relay
- python314Packages.mmengine
- python314Packages.mmcv

  ✅ 52 packages built:

- adscan
- aider-chat
- gnome-frog
- humanbound
- python314Packages.langchain-anthropic
- python314Packages.langchain-azure-dynamic-sessions
- python314Packages.langchain-chroma
- langgraph-cli (python314Packages.langgraph-cli)
- python314Packages.langchain
- python314Packages.langchain-google-genai
- python314Packages.langchain-groq
- python314Packages.jupysql-plugin
- python314Packages.langchain-fireworks
- python314Packages.langchain-ollama
- python314Packages.langchain-core
- python314Packages.langchain-protocol
- python314Packages.langchain-mistralai
- python314Packages.langchain-tests
- python314Packages.langchain-text-splitters
- python314Packages.langchain-openai
- python314Packages.langgraph
- python314Packages.langgraph-checkpoint
- python314Packages.langchain-huggingface
- python314Packages.langgraph-checkpoint-postgres
- python314Packages.langgraph-checkpoint-sqlite
- python314Packages.langgraph-prebuilt
- python314Packages.langgraph-runtime-inmem
- python314Packages.langgraph-sdk
- python314Packages.langchain-aws
- python314Packages.langsmith
- lasuite-docs
- python314Packages.langchain-deepseek
- python314Packages.langchain-perplexity
- python314Packages.posthog
- lasuite-meet
- python315Packages.langchain-protocol
- python314Packages.langchain-xai
- python314Packages.langchain-classic
- python314Packages.langchain-community
- python314Packages.ploomber-core
- python314Packages.sphinx-llm
- python314Packages.langchain-sail
- python314Packages.databricks-sdk
- python314Packages.mlflow-skinny
- python314Packages.sagemaker-mlflow
- python314Packages.mlflow-tracing
- python314Packages.langchain-mongodb
- python314Packages.langgraph-checkpoint-mongodb
- python314Packages.daft
- python314Packages.mlflow
- mlflow-server
- python314Packages.langgraph-store-mongodb

---
### `aarch64-darwin`

  ❌ 24 packages failed to build:

- python314Packages.langchain-chroma
- python314Packages.great-tables
- python314Packages.jupysql
- python314Packages.langchain-fireworks
- python314Packages.langgraph-checkpoint-postgres
- python314Packages.langchain-huggingface
- headroom
- python314Packages.daft
- python314Packages.shiny
- tftui
- humanbound
- python314Packages.nemo-relay
- python314Packages.sagemaker-mlflow
- aider-chat-with-help
- aider-chat-with-bedrock
- vectorcode
- aider-chat-full
- aider-chat-with-playwright
- aider-chat-with-browser
- vimPlugins.vectorcode-nvim
- python314Packages.mlflow
- mlflow-server
- python314Packages.mmengine
- python314Packages.mmcv

  ✅ 39 packages built:

- langgraph-cli (python314Packages.langgraph-cli)
- python314Packages.langchain-deepseek
- python314Packages.langchain-groq
- python314Packages.langchain-mistralai
- python314Packages.langchain-azure-dynamic-sessions
- python314Packages.langchain-ollama
- python314Packages.langchain-openai
- python314Packages.langchain-perplexity
- python314Packages.langchain-protocol
- python314Packages.langchain-tests
- python314Packages.langchain-text-splitters
- python314Packages.langgraph
- python314Packages.langgraph-checkpoint
- python314Packages.langchain-core
- python314Packages.langgraph-checkpoint-sqlite
- python314Packages.langchain
- python314Packages.langgraph-prebuilt
- python314Packages.langgraph-sdk
- python314Packages.langgraph-runtime-inmem
- python314Packages.langsmith
- python314Packages.langchain-anthropic
- python314Packages.databricks-sdk
- python314Packages.jupysql-plugin
- python314Packages.langchain-aws
- python314Packages.ploomber-core
- python314Packages.posthog
- python314Packages.sphinx-llm
- python315Packages.langchain-protocol
- aider-chat
- python314Packages.mlflow-skinny
- python314Packages.langchain-google-genai
- python314Packages.langchain-classic
- python314Packages.mlflow-tracing
- python314Packages.langchain-xai
- python314Packages.langchain-community
- python314Packages.langchain-sail
- python314Packages.langchain-mongodb
- python314Packages.langgraph-store-mongodb
- python314Packages.langgraph-checkpoint-mongodb

---

Error logs: `x86_64-linux`

headroom
<pre>headroom, version 0.46.0
Finished versionCheckPhase
setting known thread variables to default: 1
 OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 BLIS_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 NUMBA_NUM_THREADS=1 NUMEXPR_NUM_THREADS=1
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: headroom
Running phase: pythonMetadataCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonMetadataCheckPhase&quot; }
Executing pythonMetadataCheckPhase
No package metadata was found for headroom
This usually means that the derivation&#x27;s pname does not correspond to the project name, as found on PyPI, in pyproject.toml, or in setup.{py,cfg}.
Use the normalized name for the derivation&#x27;s pname and its attribute name in python3Packages.
See https://packaging.python.org/en/latest/specifications/name-normalization/.</pre>

aider-chat-with-bedrock
<pre>Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
setting known thread variables to default: 1
 OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 BLIS_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 NUMBA_NUM_THREADS=1 NUMEXPR_NUM_THREADS=1
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Running phase: pythonMetadataCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonMetadataCheckPhase&quot; }
Executing pythonMetadataCheckPhase
No package metadata was found for aider-chat-bedrock
This usually means that the derivation&#x27;s pname does not correspond to the project name, as found on PyPI, in pyproject.toml, or in setup.{py,cfg}.
Use the normalized name for the derivation&#x27;s pname and its attribute name in python3Packages.
See https://packaging.python.org/en/latest/specifications/name-normalization/.</pre>

aider-chat-full
<pre>Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
setting known thread variables to default: 1
 OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 BLIS_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 NUMBA_NUM_THREADS=1 NUMEXPR_NUM_THREADS=1
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Running phase: pythonMetadataCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonMetadataCheckPhase&quot; }
Executing pythonMetadataCheckPhase
No package metadata was found for aider-chat-playwright-browser-help-bedrock
This usually means that the derivation&#x27;s pname does not correspond to the project name, as found on PyPI, in pyproject.toml, or in setup.{py,cfg}.
Use the normalized name for the derivation&#x27;s pname and its attribute name in python3Packages.
See https://packaging.python.org/en/latest/specifications/name-normalization/.</pre>

lasuite-drive
<pre>Rewriting #! /nix/store/q76h188d5hfmxkqxkavljz0vl482sq7p-bash-5.3p20/bin/bash -e to #!/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Running phase: pythonMetadataCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonMetadataCheckPhase&quot; }
Executing pythonMetadataCheckPhase
No package metadata was found for lasuite-drive
This usually means that the derivation&#x27;s pname does not correspond to the project name, as found on PyPI, in pyproject.toml, or in setup.{py,cfg}.
Use the normalized name for the derivation&#x27;s pname and its attribute name in python3Packages.
See https://packaging.python.org/en/latest/specifications/name-normalization/.</pre>

aider-chat-with-playwright
<pre>Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
setting known thread variables to default: 1
 OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 BLIS_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 NUMBA_NUM_THREADS=1 NUMEXPR_NUM_THREADS=1
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Running phase: pythonMetadataCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonMetadataCheckPhase&quot; }
Executing pythonMetadataCheckPhase
No package metadata was found for aider-chat-playwright
This usually means that the derivation&#x27;s pname does not correspond to the project name, as found on PyPI, in pyproject.toml, or in setup.{py,cfg}.
Use the normalized name for the derivation&#x27;s pname and its attribute name in python3Packages.
See https://packaging.python.org/en/latest/specifications/name-normalization/.</pre>

python314Packages.jupysql
<pre>
src/tests/test_util.py::test_no_errors_with_stored_query[boxplot]
  /nix/store/awybn4s0b0ia2ci5jyapvlaz6389c26s-python3.14-jupysql-0.11.1/lib/python3.14/site-packages/sql/plot.py:240: MatplotlibDeprecationWarning: vert: bool was deprecated in Matplotlib 3.11 and will be removed in 3.13. Use orientation: {&#x27;vertical&#x27;, &#x27;horizontal&#x27;} instead.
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
===== 8 failed, 617 passed, 20 deselected, 5 xfailed, 7 warnings in 13.59s =====
Closing duckdb://
Closing sqlite://
Closing DuckDBPyConnection
Closing Connection</pre>

aider-chat-with-help
<pre>Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
setting known thread variables to default: 1
 OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 BLIS_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 NUMBA_NUM_THREADS=1 NUMEXPR_NUM_THREADS=1
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Running phase: pythonMetadataCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonMetadataCheckPhase&quot; }
Executing pythonMetadataCheckPhase
No package metadata was found for aider-chat-help
This usually means that the derivation&#x27;s pname does not correspond to the project name, as found on PyPI, in pyproject.toml, or in setup.{py,cfg}.
Use the normalized name for the derivation&#x27;s pname and its attribute name in python3Packages.
See https://packaging.python.org/en/latest/specifications/name-normalization/.</pre>

aider-chat-with-browser
<pre>Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
setting known thread variables to default: 1
 OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 BLIS_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 NUMBA_NUM_THREADS=1 NUMEXPR_NUM_THREADS=1
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Running phase: pythonMetadataCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonMetadataCheckPhase&quot; }
Executing pythonMetadataCheckPhase
No package metadata was found for aider-chat-browser
This usually means that the derivation&#x27;s pname does not correspond to the project name, as found on PyPI, in pyproject.toml, or in setup.{py,cfg}.
Use the normalized name for the derivation&#x27;s pname and its attribute name in python3Packages.
See https://packaging.python.org/en/latest/specifications/name-normalization/.</pre>

python314Packages.shiny
<pre>                f&quot;reactive.calc {kind} event limited_event&quot;,
                &quot;reactive.effect reader&quot;,
            ]
        )
E       AssertionError: assert [&#x27;reactive.ca...ffect reader&#x27;] == [&#x27;reactive.ca...ffect reader&#x27;]
E
E         At index 2 diff: &#x27;reactive.effect my_effect&#x27; != &#x27;reactive.effect reader&#x27;
E         Left contains one more item: &#x27;reactive.effect reader&#x27;
E         Use -v to get more diff

tests/pytest/test_ratelimit.py:495: AssertionError
============================= slowest 6 durations ==============================

(6 durations &lt; 5s hidden.)
=========================== short test summary info ============================
FAILED tests/pytest/test_ratelimit.py::test_otel_only_the_users_reactives_record_spans[debounce] - AssertionError: assert [&#x27;reactive.ca...ffect reader&#x27;] == [&#x27;reactive.ca...ff...
ERROR tests/pytest/test_json.py - ImportError while importing test module &#x27;/build/source/tests/pytest/test_js...
ERROR tests/pytest/test_shinysession.py - ImportError while importing test module &#x27;/build/source/tests/pytest/test_sh...
ERROR tests/pytest/test_test_mode.py - ImportError while importing test module &#x27;/build/source/tests/pytest/test_te...
============ 1 failed, 1590 passed, 11 skipped, 3 errors in 22.61s =============</pre>

tftui
<pre>Rewriting #! /nix/store/q76h188d5hfmxkqxkavljz0vl482sq7p-bash-5.3p20/bin/bash -e to #!/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: tftui
Running phase: pythonMetadataCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonMetadataCheckPhase&quot; }
Executing pythonMetadataCheckPhase
The &#x27;tftui&#x27; derivation has version &#x27;0.13.5&#x27; but .dist-info/METADATA specifies version &#x27;0.13.4&#x27;.
This usually means that the wrong version is hardcoded in pyproject.toml or setup.{py,cfg}.
Use the pyprojectVersionPatchHook or patch the version manually so that the project metadata matches the derivation&#x27;s version.</pre>

python314Packages.nemo-relay
<pre>            error_message = (&#x27;expected call not found.\nExpected: %s\n  Actual: %s&#x27;
                    % (expected, actual))
            raise AssertionError(error_message)

        def _error_message():
            msg = self._format_mock_failure_message(args, kwargs)
            return msg
        expected = self._call_matcher(_Call((args, kwargs), two=True))
        actual = self._call_matcher(self.call_args)
        if actual != expected:
            cause = expected if isinstance(expected, Exception) else None
&gt;           raise AssertionError(_error_message()) from cause
E           AssertionError: expected call not found.
E           Expected: mock(namespace(uuid=&#x27;259cee7c-1f33-43ff-95df-90004d57be33&#x27;, name=&#x27;MyChain&#x27;, scope_type=&#x27;Agent&#x27;, kwargs={&#x27;handle&#x27;: None, &#x27;input&#x27;: {&#x27;input&#x27;: &#x27;test&#x27;}, &#x27;metadata&#x27;: {&#x27;langchain_run_id&#x27;: &#x27;fb2f7f56-b9bf-4ba6-b014-3cc2fc02ed39&#x27;}}), output={&#x27;result&#x27;: {&#x27;type&#x27;: &#x27;command&#x27;, &#x27;command&#x27;: {&#x27;graph&#x27;: None, &#x27;update&#x27;: {&#x27;messages&#x27;: [{&#x27;type&#x27;: &#x27;tool_message&#x27;, &#x27;tool_call&#x27;: {&#x27;name&#x27;: &#x27;task&#x27;, &#x27;id&#x27;: None, &#x27;tool_call_id&#x27;: &#x27;call-1&#x27;, &#x27;content&#x27;: &#x27;done&#x27;}}]}, &#x27;resume&#x27;: None, &#x27;goto&#x27;: []}}}, metadata={&#x27;otel.status_code&#x27;: &#x27;OK&#x27;}, timestamp=&lt;ANY&gt;)
E             Actual: mock(namespace(uuid=&#x27;259cee7c-1f33-43ff-95df-90004d57be33&#x27;, name=&#x27;MyChain&#x27;, scope_type=&#x27;Agent&#x27;, kwargs={&#x27;handle&#x27;: None, &#x27;input&#x27;: {&#x27;input&#x27;: &#x27;test&#x27;}, &#x27;metadata&#x27;: {&#x27;langchain_run_id&#x27;: &#x27;fb2f7f56-b9bf-4ba6-b014-3cc2fc02ed39&#x27;}}), output={&#x27;result&#x27;: {&#x27;type&#x27;: &#x27;command&#x27;, &#x27;command&#x27;: {&#x27;graph&#x27;: None, &#x27;update&#x27;: {&#x27;messages&#x27;: [{&#x27;type&#x27;: &#x27;tool_message&#x27;, &#x27;tool_call&#x27;: {&#x27;name&#x27;: &#x27;task&#x27;, &#x27;id&#x27;: &#x27;lc_e782bcc8-2ea4-4c52-95e7-b167f37a9602&#x27;, &#x27;tool_call_id&#x27;: &#x27;call-1&#x27;, &#x27;content&#x27;: &#x27;done&#x27;}}]}, &#x27;resume&#x27;: None, &#x27;goto&#x27;: []}}}, metadata={&#x27;otel.status_code&#x27;: &#x27;OK&#x27;}, timestamp=datetime.datetime(2026, 12, 29, 20, 9, 19, 233100, tzinfo=datetime.timezone.utc))

/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11/lib/python3.14/unittest/mock.py:986: AssertionError
=========================== short test summary info ============================
FAILED python/tests/integrations/langchain_tests/test_callbacks.py::TestScopeLifecycle::test_on_chain_end_prepares_command_outputs - AssertionError: expected call not found.
================= 1 failed, 1020 passed, 362 skipped in 8.27s ==================</pre>

---

Error logs: `aarch64-linux`

aider-chat-full
<pre>copying aider/queries/tree-sitter-language-pack/csharp-tags.scm -&gt; build/lib/aider/queries/tree-sitter-language-pack
copying aider/queries/tree-sitter-language-pack/d-tags.scm -&gt; build/lib/aider/queries/tree-sitter-language-pack
copying aider/queries/tree-sitter-language-pack/dart-tags.scm -&gt; build/lib/aider/queries/tree-sitter-language-pack
copying aider/queries/tree-sitter-language-pack/elisp-tags.scm -&gt; build/lib/aider/queries/tree-sitter-language-pack
copying aider/queries/tree-sitter-language-pack/elixir-tags.scm -&gt; build/lib/aider/queries/tree-sitter-language-pack
copying aider/queries/tree-sitter-language-pack/elm-tags.scm -&gt; build/lib/aider/queries/tree-sitter-language-pack
copying aider/queries/tree-sitter-language-pack/gleam-tags.scm -&gt; build/lib/aider/queries/tree-sitter-language-pack
copying aider/queries/tree-sitter-language-pack/go-tags.scm -&gt; build/lib/aider/queries/tree-sitter-language-pack
copying aider/queries/tree-sitter-language-pack/java-tags.scm -&gt; build/lib/aider/queries/tree-sitter-language-pack
copying aider/queries/tree-sitter-language-pack/javascript-tags.scm -&gt; build/lib/aider/queries/tree-sitter-language-pack
copying aider/queries/tree-sitter-language-pack/lua-tags.scm -&gt; build/lib/aider/queries/tree-sitter-language-pack
copying aider/queries/tree-sitter-language-pack/matlab-tags.scm -&gt; build/lib/aider/queries/tree-sitter-language-pack
copying aider/queries/tree-sitter-language-pack/ocaml-tags.scm -&gt; build/lib/aider/queries/tree-sitter-language-pack
copying aider/queries/tree-sitter-language-pack/ocaml_interface-tags.scm -&gt; build/lib/aider/queries/tree-sitter-language-pack
copying aider/queries/tree-sitter-language-pack/pony-tags.scm -&gt; build/lib/aider/queries/tree-sitter-language-pack
copying aider/queries/tree-sitter-language-pack/properties-tags.scm -&gt; build/lib/aider/queries/tree-sitter-language-pack
copying aider/queries/tree-sitter-language-pack/python-tags.scm -&gt; build/lib/aider/queries/tree-sitter-language-pack
copying aider/queries/tree-sitter-language-pack/r-tags.scm -&gt; build/lib/aider/queries/tree-sitter-language-pack
copying aider/queries/tree-sitter-language-pack/racket-tags.scm -&gt; build/lib/aider/queries/tree-sitter-language-pack
copying aider/queries/tree-sitter-language-pack</pre>

python314Packages.jupysql
<pre>
src/tests/test_util.py::test_no_errors_with_stored_query[boxplot]
  /nix/store/wfc56vhcv45sdn1gp6das857vp1fx3n1-python3.14-jupysql-0.11.1/lib/python3.14/site-packages/sql/plot.py:240: MatplotlibDeprecationWarning: vert: bool was deprecated in Matplotlib 3.11 and will be removed in 3.13. Use orientation: {&#x27;vertical&#x27;, &#x27;horizontal&#x27;} instead.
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
===== 8 failed, 617 passed, 20 deselected, 5 xfailed, 7 warnings in 23.13s =====
Closing duckdb://
Closing sqlite://
Closing DuckDBPyConnection
Closing Connection</pre>

lasuite-drive
<pre>stripping (with command strip and flags -S -p) in /nix/store/y62a3k5gfjyj0bbdq96dy1v0js4fs567-lasuite-drive-0.19.0/lib /nix/store/y62a3k5gfjyj0bbdq96dy1v0js4fs567-lasuite-drive-0.19.0/bin
Rewriting #! /nix/store/mwcsb6byym2vjz1vy8996ii7pf7hnfds-bash-5.3p20/bin/bash -e to #!/nix/store/hx7126sihp5cwj1fk5p4yklh493qsayd-python3-3.14.11
Rewriting #!/nix/store/hx7126sihp5cwj1fk5p4yklh493qsayd-python3-3.14.11/bin/python to #!/nix/store/hx7126sihp5cwj1fk5p4yklh493qsayd-python3-3.14.11
wrapping `/nix/store/y62a3k5gfjyj0bbdq96dy1v0js4fs567-lasuite-drive-0.19.0/bin/.manage.py&#x27;...
Rewriting #! /nix/store/mwcsb6byym2vjz1vy8996ii7pf7hnfds-bash-5.3p20/bin/bash -e to #!/nix/store/hx7126sihp5cwj1fk5p4yklh493qsayd-python3-3.14.11
Rewriting #! /nix/store/mwcsb6byym2vjz1vy8996ii7pf7hnfds-bash-5.3p20/bin/bash -e to #!/nix/store/hx7126sihp5cwj1fk5p4yklh493qsayd-python3-3.14.11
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
No package metadata was found for lasuite-drive
This usually means that the derivation&#x27;s pname does not correspond to the project name, as found on PyPI, in pyproject.toml, or in setup.{py,cfg}.
Use the normalized name for the derivation&#x27;s pname and its attribute name in python3Packages.
See https://packaging.python.org/en/latest/specifications/name-normalization/.</pre>

tftui
<pre>checking for references to /build/ in /nix/store/pwp0f97mvskh2p14nnqi4dcq8ddb5n5r-tftui-0.13.5...
patching script interpreter paths in /nix/store/pwp0f97mvskh2p14nnqi4dcq8ddb5n5r-tftui-0.13.5
stripping (with command strip and flags -S -p) in /nix/store/pwp0f97mvskh2p14nnqi4dcq8ddb5n5r-tftui-0.13.5/lib /nix/store/pwp0f97mvskh2p14nnqi4dcq8ddb5n5r-tftui-0.13.5/bin
Rewriting #! /nix/store/mwcsb6byym2vjz1vy8996ii7pf7hnfds-bash-5.3p20/bin/bash -e to #!/nix/store/hx7126sihp5cwj1fk5p4yklh493qsayd-python3-3.14.11
Rewriting #!/nix/store/hx7126sihp5cwj1fk5p4yklh493qsayd-python3-3.14.11/bin/python3.14 to #!/nix/store/hx7126sihp5cwj1fk5p4yklh493qsayd-python3-3.14.11
wrapping `/nix/store/pwp0f97mvskh2p14nnqi4dcq8ddb5n5r-tftui-0.13.5/bin/.tftui-wrapped&#x27;...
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

python314Packages.shiny
<pre>creating build/bdist.linux-aarch64/wheel/shiny/templates/package/js-react/srcts
copying build/lib/shiny/templates/package/js-react/srcts/index.tsx -&gt; build/bdist.linux-aarch64/wheel/./shiny/templates/package/js-react/srcts
creating build/bdist.linux-aarch64/wheel/shiny/templates/package/js-react/example-app
copying build/lib/shiny/templates/package/js-react/example-app/app.py -&gt; build/bdist.linux-aarch64/wheel/./shiny/templates/package/js-react/example-app
copying build/lib/shiny/templates/package/js-react/pyproject.toml -&gt; build/bdist.linux-aarch64/wheel/./shiny/templates/package/js-react
copying build/lib/shiny/templates/package/js-react/tsconfig.json -&gt; build/bdist.linux-aarch64/wheel/./shiny/templates/package/js-react
copying build/lib/shiny/templates/package/js-react/package.json -&gt; build/bdist.linux-aarch64/wheel/./shiny/templates/package/js-react
copying build/lib/shiny/templates/package/js-react/_template.json -&gt; build/bdist.linux-aarch64/wheel/./shiny/templates/package/js-react
copying build/lib/shiny/templates/package/js-react/.gitignore -&gt; build/bdist.linux-aarch64/wheel/./shiny/templates/package/js-react
creating build/bdist.linux-aarch64/wheel/shiny/templates/package/js-react/custom_component
copying build/lib/shiny/templates/package/js-react/custom_component/custom_component.py -&gt; build/bdist.linux-aarch64/wheel/./shiny/templates/package/js-react/custom_component
copying build/lib/shiny/templates/package/js-react/custom_component/__init__.py -&gt; build/bdist.linux-aarch64/wheel/./shiny/templates/package/js-react/custom_component
copying build/lib/shiny/templates/package/js-react/README.md -&gt; build/bdist.linux-aarch64/wheel/./shiny/templates/package/js-react
copying build/lib/shiny/templates/package/js-react/package-lock.json -&gt; build/bdist.linux-aarch64/wheel/./shiny/templates/package/js-react
creating build/bdist.linux-aarch64/wheel/shiny/templates/package/js-output
creating build/bdist.linux-aarch64/wheel/shiny/templates/package/js-output/srcts
copying build/lib/shiny/templates/package/js-output/srcts/index.ts -&gt; build/bdist.linux-aarch64/wheel/./shiny/templates/package/js-output/srcts
creating build/bdist.linux-aarch64/wheel/shiny/templates/package/js-output/example-app
copying build/lib/shiny/templates/package/js-output/example-app/app.py -&gt; build/bdist.linux-aarch64/wheel/./shiny/templates/package/js-output/example-app
copying build/lib/shiny/temp</pre>

python314Packages.nemo-relay
<pre>            error_message = (&#x27;expected call not found.\nExpected: %s\n  Actual: %s&#x27;
                    % (expected, actual))
            raise AssertionError(error_message)

        def _error_message():
            msg = self._format_mock_failure_message(args, kwargs)
            return msg
        expected = self._call_matcher(_Call((args, kwargs), two=True))
        actual = self._call_matcher(self.call_args)
        if actual != expected:
            cause = expected if isinstance(expected, Exception) else None
&gt;           raise AssertionError(_error_message()) from cause
E           AssertionError: expected call not found.
E           Expected: mock(namespace(uuid=&#x27;95e129b1-2907-4076-b958-44993a0541c3&#x27;, name=&#x27;MyChain&#x27;, scope_type=&#x27;Agent&#x27;, kwargs={&#x27;handle&#x27;: None, &#x27;input&#x27;: {&#x27;input&#x27;: &#x27;test&#x27;}, &#x27;metadata&#x27;: {&#x27;langchain_run_id&#x27;: &#x27;3bea92b6-4be3-4544-ae63-47fa95b196d8&#x27;}}), output={&#x27;result&#x27;: {&#x27;type&#x27;: &#x27;command&#x27;, &#x27;command&#x27;: {&#x27;graph&#x27;: None, &#x27;update&#x27;: {&#x27;messages&#x27;: [{&#x27;type&#x27;: &#x27;tool_message&#x27;, &#x27;tool_call&#x27;: {&#x27;name&#x27;: &#x27;task&#x27;, &#x27;id&#x27;: None, &#x27;tool_call_id&#x27;: &#x27;call-1&#x27;, &#x27;content&#x27;: &#x27;done&#x27;}}]}, &#x27;resume&#x27;: None, &#x27;goto&#x27;: []}}}, metadata={&#x27;otel.status_code&#x27;: &#x27;OK&#x27;}, timestamp=&lt;ANY&gt;)
E             Actual: mock(namespace(uuid=&#x27;95e129b1-2907-4076-b958-44993a0541c3&#x27;, name=&#x27;MyChain&#x27;, scope_type=&#x27;Agent&#x27;, kwargs={&#x27;handle&#x27;: None, &#x27;input&#x27;: {&#x27;input&#x27;: &#x27;test&#x27;}, &#x27;metadata&#x27;: {&#x27;langchain_run_id&#x27;: &#x27;3bea92b6-4be3-4544-ae63-47fa95b196d8&#x27;}}), output={&#x27;result&#x27;: {&#x27;type&#x27;: &#x27;command&#x27;, &#x27;command&#x27;: {&#x27;graph&#x27;: None, &#x27;update&#x27;: {&#x27;messages&#x27;: [{&#x27;type&#x27;: &#x27;tool_message&#x27;, &#x27;tool_call&#x27;: {&#x27;name&#x27;: &#x27;task&#x27;, &#x27;id&#x27;: &#x27;lc_f612ceeb-77e2-40a4-a216-0dab1f40643f&#x27;, &#x27;tool_call_id&#x27;: &#x27;call-1&#x27;, &#x27;content&#x27;: &#x27;done&#x27;}}]}, &#x27;resume&#x27;: None, &#x27;goto&#x27;: []}}}, metadata={&#x27;otel.status_code&#x27;: &#x27;OK&#x27;}, timestamp=datetime.datetime(2026, 12, 29, 20, 8, 24, 400019, tzinfo=datetime.timezone.utc))

/nix/store/hx7126sihp5cwj1fk5p4yklh493qsayd-python3-3.14.11/lib/python3.14/unittest/mock.py:986: AssertionError
=========================== short test summary info ============================
FAILED python/tests/integrations/langchain_tests/test_callbacks.py::TestScopeLifecycle::test_on_chain_end_prepares_command_outputs - AssertionError: expected call not found.
================= 1 failed, 1020 passed, 362 skipped in 7.43s ==================</pre>

---

Error logs: `aarch64-darwin`

python314Packages.jupysql
<pre>Executing pythonMetadataCheckPhase
Running phase: pytestCheckPhase
Executing pytestCheckPhase
setting known thread variables to default: 1
 OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 BLIS_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 NUMBA_NUM_THREADS=1 NUMEXPR_NUM_THREADS=1
pytest flags: -m pytest --ignore-glob=src/tests/integration --ignore-glob=src/tests/test_parse.py --ignore-glob=src/tests/test_ggplot.py --ignore-glob=src/tests/test_plot.py --ignore-glob=src/tests/test_magic.py --ignore-glob=src/tests/test_magic_plot.py --ignore-glob=src/tests/test_widget.py -k not\ \(test_columns_with_missing_values\[empty-dictionaries\]\)\ and\ not\ \(test_resultset_polars_dataframe\)\ and\ not\ \(test_resultset_getitem\)\ and\ not\ \(test_resultset_dict\)\ and\ not\ \(test_resultset_len\)\ and\ not\ \(test_resultset_dicts\)\ and\ not\ \(test_resultset_dataframe\)\ and\ not\ \(test_resultset_csv\)\ and\ not\ \(test_resultset_str\)\ and\ not\ \(test_resultset_repr_html_when_feedback_is_2\)\ and\ not\ \(test_resultset_repr_html_with_reduced_feedback\)\ and\ not\ \(test_invalid_operation_error\)\ and\ not\ \(test_resultset_config_autolimit_dict\)\ and\ not\ \(test_calling_legacy_plotting_functions_displays_warning\)\ and\ not\ \(test_no_errors_with_stored_query\)
============================= test session starts ==============================
platform darwin -- Python 3.14.11, pytest-9.2.0, pluggy-1.7.0
rootdir: /nix/var/nix/builds/nix-86266-2991872023/source
configfile: pyproject.toml
collected 650 items / 24 deselected / 626 selected

src/tests/test_column_guesser.py ........                                [  1%]
src/tests/test_command.py ..................                             [  4%]
src/tests/test_config.py .................................               [  9%]
src/tests/test_connection.py FF.......................F................. [ 16%]
F................................................FFFF................... [ 27%]
................................                                         [ 32%]
src/tests/test_display.py ...                                            [ 33%]
src/tests/test_extract_tables.py .......                 </pre>

tftui
<pre>checking for references to /nix/var/nix/builds/nix-57635-3710162127/ in /nix/store/g2l1mhsm171w4swwni2qppgrbp8yzwrk-tftui-0.13.5...
patching script interpreter paths in /nix/store/g2l1mhsm171w4swwni2qppgrbp8yzwrk-tftui-0.13.5
stripping (with command strip and flags -S) in /nix/store/g2l1mhsm171w4swwni2qppgrbp8yzwrk-tftui-0.13.5/lib /nix/store/g2l1mhsm171w4swwni2qppgrbp8yzwrk-tftui-0.13.5/bin
Rewriting #! /nix/store/xqc34cbrl0n9cs00cpk2yszdnh2ivkc6-bash-5.3p20/bin/bash -e to #!/nix/store/xbqiskk9nqbql6vjy53jdvvn04nda3ay-python3-3.14.11
Rewriting #!/nix/store/xbqiskk9nqbql6vjy53jdvvn04nda3ay-python3-3.14.11/bin/python3.14 to #!/nix/store/xbqiskk9nqbql6vjy53jdvvn04nda3ay-python3-3.14.11
wrapping `/nix/store/g2l1mhsm171w4swwni2qppgrbp8yzwrk-tftui-0.13.5/bin/.tftui-wrapped&#x27;...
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

python314Packages.nemo-relay
<pre>            error_message = (&#x27;expected call not found.\nExpected: %s\n  Actual: %s&#x27;
                    % (expected, actual))
            raise AssertionError(error_message)

        def _error_message():
            msg = self._format_mock_failure_message(args, kwargs)
            return msg
        expected = self._call_matcher(_Call((args, kwargs), two=True))
        actual = self._call_matcher(self.call_args)
        if actual != expected:
            cause = expected if isinstance(expected, Exception) else None
&gt;           raise AssertionError(_error_message()) from cause
E           AssertionError: expected call not found.
E           Expected: mock(namespace(uuid=&#x27;a7d525a6-88a1-48e0-995b-c381bd96cd09&#x27;, name=&#x27;MyChain&#x27;, scope_type=&#x27;Agent&#x27;, kwargs={&#x27;handle&#x27;: None, &#x27;input&#x27;: {&#x27;input&#x27;: &#x27;test&#x27;}, &#x27;metadata&#x27;: {&#x27;langchain_run_id&#x27;: &#x27;6fce537e-d3dc-4a02-869c-51b9713989cd&#x27;}}), output={&#x27;result&#x27;: {&#x27;type&#x27;: &#x27;command&#x27;, &#x27;command&#x27;: {&#x27;graph&#x27;: None, &#x27;update&#x27;: {&#x27;messages&#x27;: [{&#x27;type&#x27;: &#x27;tool_message&#x27;, &#x27;tool_call&#x27;: {&#x27;name&#x27;: &#x27;task&#x27;, &#x27;id&#x27;: None, &#x27;tool_call_id&#x27;: &#x27;call-1&#x27;, &#x27;content&#x27;: &#x27;done&#x27;}}]}, &#x27;resume&#x27;: None, &#x27;goto&#x27;: []}}}, metadata={&#x27;otel.status_code&#x27;: &#x27;OK&#x27;}, timestamp=&lt;ANY&gt;)
E             Actual: mock(namespace(uuid=&#x27;a7d525a6-88a1-48e0-995b-c381bd96cd09&#x27;, name=&#x27;MyChain&#x27;, scope_type=&#x27;Agent&#x27;, kwargs={&#x27;handle&#x27;: None, &#x27;input&#x27;: {&#x27;input&#x27;: &#x27;test&#x27;}, &#x27;metadata&#x27;: {&#x27;langchain_run_id&#x27;: &#x27;6fce537e-d3dc-4a02-869c-51b9713989cd&#x27;}}), output={&#x27;result&#x27;: {&#x27;type&#x27;: &#x27;command&#x27;, &#x27;command&#x27;: {&#x27;graph&#x27;: None, &#x27;update&#x27;: {&#x27;messages&#x27;: [{&#x27;type&#x27;: &#x27;tool_message&#x27;, &#x27;tool_call&#x27;: {&#x27;name&#x27;: &#x27;task&#x27;, &#x27;id&#x27;: &#x27;lc_ac4e5fc6-4358-44f2-89e0-a84d78185951&#x27;, &#x27;tool_call_id&#x27;: &#x27;call-1&#x27;, &#x27;content&#x27;: &#x27;done&#x27;}}]}, &#x27;resume&#x27;: None, &#x27;goto&#x27;: []}}}, metadata={&#x27;otel.status_code&#x27;: &#x27;OK&#x27;}, timestamp=datetime.datetime(2026, 12, 29, 20, 8, 16, 612835, tzinfo=datetime.timezone.utc))

/nix/store/xbqiskk9nqbql6vjy53jdvvn04nda3ay-python3-3.14.11/lib/python3.14/unittest/mock.py:986: AssertionError
=========================== short test summary info ============================
FAILED python/tests/integrations/langchain_tests/test_callbacks.py::TestScopeLifecycle::test_on_chain_end_prepares_command_outputs - AssertionError: expected call not found.
================= 1 failed, 1020 passed, 362 skipped in 7.25s ==================</pre>

aider-chat-with-bedrock
<pre>copying aider/queries/tree-sitter-language-pack/csharp-tags.scm -&gt; build/lib/aider/queries/tree-sitter-language-pack
copying aider/queries/tree-sitter-language-pack/d-tags.scm -&gt; build/lib/aider/queries/tree-sitter-language-pack
copying aider/queries/tree-sitter-language-pack/dart-tags.scm -&gt; build/lib/aider/queries/tree-sitter-language-pack
copying aider/queries/tree-sitter-language-pack/elisp-tags.scm -&gt; build/lib/aider/queries/tree-sitter-language-pack
copying aider/queries/tree-sitter-language-pack/elixir-tags.scm -&gt; build/lib/aider/queries/tree-sitter-language-pack
copying aider/queries/tree-sitter-language-pack/elm-tags.scm -&gt; build/lib/aider/queries/tree-sitter-language-pack
copying aider/queries/tree-sitter-language-pack/gleam-tags.scm -&gt; build/lib/aider/queries/tree-sitter-language-pack
copying aider/queries/tree-sitter-language-pack/go-tags.scm -&gt; build/lib/aider/queries/tree-sitter-language-pack
copying aider/queries/tree-sitter-language-pack/java-tags.scm -&gt; build/lib/aider/queries/tree-sitter-language-pack
copying aider/queries/tree-sitter-language-pack/javascript-tags.scm -&gt; build/lib/aider/queries/tree-sitter-language-pack
copying aider/queries/tree-sitter-language-pack/lua-tags.scm -&gt; build/lib/aider/queries/tree-sitter-language-pack
copying aider/queries/tree-sitter-language-pack/matlab-tags.scm -&gt; build/lib/aider/queries/tree-sitter-language-pack
copying aider/queries/tree-sitter-language-pack/ocaml-tags.scm -&gt; build/lib/aider/queries/tree-sitter-language-pack
copying aider/queries/tree-sitter-language-pack/ocaml_interface-tags.scm -&gt; build/lib/aider/queries/tree-sitter-language-pack
copying aider/queries/tree-sitter-language-pack/pony-tags.scm -&gt; build/lib/aider/queries/tree-sitter-language-pack
copying aider/queries/tree-sitter-language-pack/properties-tags.scm -&gt; build/lib/aider/queries/tree-sitter-language-pack
copying aider/queries/tree-sitter-language-pack/python-tags.scm -&gt; build/lib/aider/queries/tree-sitter-language-pack
copying aider/queries/tree-sitter-language-pack/r-tags.scm -&gt; build/lib/aider/queries/tree-sitter-language-pack
copying aider/queries/tree-sitter-language-pack/racket-tags.scm -&gt; build/lib/aider/queries/tree-sitter-language-pack
copying aider/queries/tree-sitter-language-pack</pre>

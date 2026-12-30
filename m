From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] python3Packages.{langchain,langgraph,langsmith}: update and fixes
Date: Wed, 30 Dec 2026 20:04:36 +0000
Message-ID: <606194.c8233098370@nixpkgs.nixlore.dev>
In-Reply-To: <606194@nixpkgs.nixlore.dev>
References: <606194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606194#issuecomment-8233098370
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 606194 --checkout commit`
Commit: `faba0aae32aaf7a33588a206c538b8df00127cd3`

---
### `aarch64-darwin`

  ❌ 23 packages failed to build:

- aider-chat-with-bedrock
- aider-chat-with-playwright
- aider-chat-with-help
- humanbound
- mlflow-server
- python314Packages.daft
- aider-chat-with-browser
- headroom
- python314Packages.langchain-chroma
- python314Packages.jupysql
- python314Packages.great-tables
- python314Packages.langgraph-checkpoint-postgres
- python314Packages.mlflow
- python314Packages.langchain-fireworks
- python314Packages.langchain-huggingface
- aider-chat-full
- python314Packages.sagemaker-mlflow
- python314Packages.shiny
- tftui
- python314Packages.mmengine
- python314Packages.mmcv
- vectorcode
- vimPlugins.vectorcode-nvim

  ✅ 40 packages built:

- aider-chat
- langgraph-cli (python314Packages.langgraph-cli)
- python314Packages.databricks-sdk
- python314Packages.jupysql-plugin
- python314Packages.langchain
- python314Packages.langchain-anthropic
- python314Packages.langchain-aws
- python314Packages.langchain-azure-dynamic-sessions
- python314Packages.langchain-classic
- python314Packages.langchain-community
- python314Packages.langchain-core
- python314Packages.langchain-deepseek
- python314Packages.langchain-google-genai
- python314Packages.langchain-groq
- python314Packages.langchain-mistralai
- python314Packages.langchain-mongodb
- python314Packages.langchain-ollama
- python314Packages.langchain-openai
- python314Packages.langchain-perplexity
- python314Packages.langchain-protocol
- python314Packages.langchain-sail
- python314Packages.langchain-tests
- python314Packages.langchain-text-splitters
- python314Packages.langchain-xai
- python314Packages.langgraph
- python314Packages.langgraph-checkpoint
- python314Packages.langgraph-checkpoint-mongodb
- python314Packages.langgraph-checkpoint-sqlite
- python314Packages.langgraph-prebuilt
- python314Packages.langgraph-runtime-inmem
- python314Packages.langgraph-sdk
- python314Packages.langgraph-store-mongodb
- python314Packages.langsmith
- python314Packages.mlflow-skinny
- python314Packages.mlflow-tracing
- python314Packages.nemo-relay
- python314Packages.ploomber-core
- python314Packages.posthog
- python314Packages.sphinx-llm
- python315Packages.langchain-protocol

---

Error logs: `aarch64-darwin`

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
src/tests/test_config.py::test_config_loads_query_element_as_url_params
  /nix/store/bimivf9dlwz3kycnyzylr9p89bm0bjpa-python3.14-jupysql-0.11.1/lib/python3.14/site-packages/sql/connection/connection.py:426: SAWarning: Query string argument(s) &#x27;param1&#x27;, &#x27;param2&#x27; are not accepted by the pysqlite driver and are being ignored; SQLite URI arguments require that &#x27;uri=true&#x27; also be present in the URL. (Background on this warning at: https://sqlalche.me/e/21/squa)
    engine = sqlalchemy.create_engine(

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
===== 8 failed, 615 passed, 24 deselected, 3 xfailed, 6 warnings in 15.45s =====
Closing duckdb://
Closing sqlite://
Closing DuckDBPyConnection
Closing Connection</pre>

tftui
<pre>wrapping `/nix/store/g2l1mhsm171w4swwni2qppgrbp8yzwrk-tftui-0.13.5/bin/.tftui-wrapped&#x27;...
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

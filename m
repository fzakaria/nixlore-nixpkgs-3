From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] python3Packages.{langchain,langgraph,langsmith}: update and fixes
Date: Wed, 23 Dec 2026 00:31:53 +0000
Message-ID: <606194.c7973505495@nixpkgs.nixlore.dev>
In-Reply-To: <606194@nixpkgs.nixlore.dev>
References: <606194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606194#issuecomment-7973505495
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223003153.GGhKai9dgaztFquDn3l0lO_9UMAQNp6rwJZgZ2OPQpQ@z>

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 606194 --checkout commit`
Commit: `89ea47fb6625dc43290917249c0dbef04e839087`

---
### `aarch64-darwin`

  ❌ 37 packages failed to build:

- mlflow-server
- python313Packages.databricks-sdk
- python313Packages.langchain-aws
- python313Packages.langchain-classic
- python313Packages.langchain-community
- python313Packages.langchain-deepseek
- python313Packages.langchain-mongodb
- python313Packages.langchain-openai
- python313Packages.langchain-sail
- python313Packages.langchain-xai
- python313Packages.langgraph-checkpoint-mongodb
- python313Packages.langgraph-store-mongodb
- python313Packages.mlflow
- python313Packages.mlflow-skinny
- python313Packages.mlflow-tracing
- python313Packages.sagemaker-mlflow
- python313Packages.daft
- python314Packages.databricks-sdk
- python314Packages.langchain-aws
- python314Packages.langchain-classic
- python314Packages.langchain-community
- python314Packages.langchain-deepseek
- python314Packages.daft
- python314Packages.langchain-mongodb
- python314Packages.langchain-openai
- python314Packages.langchain-sail
- python314Packages.langchain-xai
- python314Packages.langgraph-checkpoint-mongodb
- python314Packages.langgraph-store-mongodb
- python314Packages.mlflow
- python314Packages.mlflow-skinny
- python314Packages.mlflow-tracing
- python313Packages.mmengine
- python313Packages.mmcv
- python314Packages.sagemaker-mlflow
- python314Packages.mmengine
- python314Packages.mmcv

  ✅ 76 packages built:

- aider-chat
- aider-chat-with-bedrock
- aider-chat-with-playwright
- aider-chat-with-browser
- aider-chat-with-help
- aider-chat-full
- humanbound
- langgraph-cli
- headroom
- python313Packages.great-tables
- python313Packages.langchain
- python313Packages.langchain-anthropic
- python313Packages.langchain-azure-dynamic-sessions
- python313Packages.langchain-chroma
- python313Packages.langchain-core
- python313Packages.jupysql-plugin
- python313Packages.langchain-google-genai
- python313Packages.langchain-groq
- python313Packages.jupysql
- python313Packages.langchain-mistralai
- python313Packages.langchain-ollama
- python313Packages.langchain-perplexity
- python313Packages.langchain-protocol
- python313Packages.langchain-tests
- python313Packages.langchain-text-splitters
- python313Packages.langgraph
- python313Packages.langgraph-checkpoint
- python313Packages.langgraph-checkpoint-postgres
- python313Packages.langgraph-checkpoint-sqlite
- python313Packages.langgraph-cli
- python313Packages.langgraph-prebuilt
- python313Packages.langgraph-runtime-inmem
- python313Packages.langgraph-sdk
- python313Packages.langsmith
- python313Packages.langchain-fireworks
- python313Packages.langchain-huggingface
- python313Packages.nemo-relay
- python313Packages.ploomber-core
- python313Packages.posthog
- python313Packages.shiny
- python313Packages.sphinx-llm
- python314Packages.great-tables
- python314Packages.jupysql
- python314Packages.jupysql-plugin
- python314Packages.langchain
- python314Packages.langchain-anthropic
- python314Packages.langchain-azure-dynamic-sessions
- python314Packages.langchain-chroma
- python314Packages.langchain-core
- python314Packages.langchain-google-genai
- python314Packages.langchain-groq
- python314Packages.langchain-huggingface
- python314Packages.langchain-mistralai
- python314Packages.langchain-ollama
- python314Packages.langchain-perplexity
- python314Packages.langchain-protocol
- python314Packages.langchain-tests
- python314Packages.langchain-text-splitters
- python314Packages.langgraph
- python314Packages.langgraph-checkpoint
- python314Packages.langgraph-checkpoint-postgres
- python314Packages.langgraph-checkpoint-sqlite
- python314Packages.langgraph-cli
- python314Packages.langgraph-prebuilt
- python314Packages.langgraph-runtime-inmem
- python314Packages.langgraph-sdk
- python314Packages.langsmith
- python314Packages.langchain-fireworks
- python314Packages.ploomber-core
- python314Packages.posthog
- python314Packages.nemo-relay
- python314Packages.shiny
- python314Packages.sphinx-llm
- tftui
- vectorcode
- vimPlugins.vectorcode-nvim

---

python313Packages.langchain-openai
<pre>------------------------------------------------------------------------------------ benchmark: 3 tests -----------------------------------------------------------------------------------
Name (time in ms)          Min                 Max                Mean            StdDev              Median                IQR            Outliers       OPS            Rounds  Iterations
-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
test_init_time          1.6439 (1.0)        3.6700 (1.0)        1.8906 (1.0)      0.1827 (1.0)        1.8143 (1.0)       0.2697 (1.0)         120;3  528.9397 (1.0)         442           1
test_init_time          1.7059 (1.04)      81.5565 (22.22)      2.0622 (1.09)     3.4536 (18.90)      1.8366 (1.01)      0.2701 (1.00)          1;2  484.9182 (0.92)        533           1
test_init_time        172.1733 (104.73)   191.3215 (52.13)    181.1977 (95.84)    8.5563 (46.82)    180.2071 (99.33)    15.8516 (58.77)         2;0    5.5188 (0.01)          6           1
-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

Legend:
  Outliers: 1 Standard Deviation from Mean; 1.5 IQR (InterQuartile Range) from 1st Quartile and 3rd Quartile.
  OPS: Operations Per Second, computed as 1 / Mean
============================= slowest 5 durations ==============================
1.45s call     tests/unit_tests/chat_models/test_azure_standard.py::TestOpenAIStandard::test_init_time
1.10s call     tests/unit_tests/chat_models/test_base_standard.py::TestOpenAIStandard::test_init_time
0.84s call     tests/unit_tests/chat_models/test_responses_standard.py::TestOpenAIResponses::test_init_time
0.60s call     tests/unit_tests/chat_models/test_stream_chunk_timeout.py::test_stream_sync_not_wrapped_by_chunk_timeout
0.46s call     tests/unit_tests/chat_models/test_azure.py::test_initialize_azure_openai_with_async_token_provider[AzureChatOpenAI]
=========================== short test summary info ============================
FAILED tests/unit_tests/chat_models/test_client_utils.py::test_new_model_per_event_loop_does_not_reuse_closed_loop_connection - PermissionError: [Errno 1] Operation not permitted
= 1 failed, 1026 passed, 1 skipped, 27 deselected, 4 xfailed, 1 xpassed, 9 warnings in 11.72s =</pre>

python314Packages.langchain-openai
<pre>------------------------------------------------------------------------------------ benchmark: 3 tests ------------------------------------------------------------------------------------
Name (time in ms)          Min                 Max                Mean             StdDev              Median                IQR            Outliers       OPS            Rounds  Iterations
--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
test_init_time          1.5596 (1.0)        4.4158 (1.63)       1.9055 (1.0)       0.1855 (1.33)       1.8263 (1.0)       0.2552 (1.00)         72;3  524.7855 (1.0)         514           1
test_init_time          1.7573 (1.13)       2.7063 (1.0)        1.9479 (1.02)      0.1394 (1.0)        1.8725 (1.03)      0.2547 (1.0)         135;1  513.3811 (0.98)        427           1
test_init_time        167.1690 (107.19)   191.1959 (70.65)    177.9009 (93.36)    10.8722 (78.01)    176.5144 (96.65)    20.7051 (81.29)         1;0    5.6211 (0.01)          6           1
--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

Legend:
  Outliers: 1 Standard Deviation from Mean; 1.5 IQR (InterQuartile Range) from 1st Quartile and 3rd Quartile.
  OPS: Operations Per Second, computed as 1 / Mean
============================= slowest 5 durations ==============================
1.41s call     tests/unit_tests/chat_models/test_azure_standard.py::TestOpenAIStandard::test_init_time
0.98s call     tests/unit_tests/chat_models/test_responses_standard.py::TestOpenAIResponses::test_init_time
0.84s call     tests/unit_tests/chat_models/test_base_standard.py::TestOpenAIStandard::test_init_time
0.45s call     tests/unit_tests/chat_models/test_stream_chunk_timeout.py::test_stream_sync_not_wrapped_by_chunk_timeout
0.25s call     tests/unit_tests/chat_models/test_stream_chunk_timeout.py::test_astream_stream_open_timeout_includes_sdk_backoff[None]
=========================== short test summary info ============================
FAILED tests/unit_tests/chat_models/test_client_utils.py::test_new_model_per_event_loop_does_not_reuse_closed_loop_connection - PermissionError: [Errno 1] Operation not permitted
= 1 failed, 1026 passed, 1 skipped, 27 deselected, 4 xfailed, 1 xpassed, 9 warnings in 11.23s =</pre>

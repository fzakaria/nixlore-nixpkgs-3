From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] python3Packages.fastmcp: 3.4.18 -> 4.1.8
Date: Wed, 04 Nov 2026 07:37:31 +0000
Message-ID: <563493.c6625381926@nixpkgs.nixlore.dev>
In-Reply-To: <563493@nixpkgs.nixlore.dev>
References: <563493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563493#issuecomment-6625381926
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261104073731.eNTZgEnaQi-AJOi0la5Oopj9Qk2RKy2BIj8feJuce_Y@z>

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 563493`
Commit: `1869510348f0f7bbce576f5bf783d565bc53a2b9`

---
### `x86_64-linux`

  ⏩ 1 package blacklisted:

- tests.nixos-functions.nixos-test

  ❌ 3 packages failed to build:

- python313Packages.pylitterbot
- python314Packages.pylitterbot
- tests.home-assistant-components.litterrobot

  ✅ 28 packages built:

- ha-mcp
- posting
- python313Packages.openapi-pydantic
- python313Packages.fastmcp-slim
- python313Packages.pydantic-monty_1
- pdf-mcp
- python314Packages.fastmcp
- python314Packages.fastmcp-slim
- python314Packages.fastmcp-tasks
- python314Packages.ha-mcp
- python314Packages.openapi-pydantic
- oterm
- python314Packages.pydantic-monty_1
- python314Packages.pydocket
- powerview
- python313Packages.pydocket
- music-assistant
- mcp-clickhouse
- mcp-nixos
- python313Packages.fastmcp-tasks
- home-assistant-custom-components.ha_mcp_tools
- python313Packages.fastmcp
- python313Packages.ha-mcp
- nixpkgs-manual
- prefect
- python314Packages.prefect
- hindsight-api-slim
- python313Packages.prefect

---
### `aarch64-linux`

  ⏩ 1 package blacklisted:

- tests.nixos-functions.nixos-test

  ❌ 10 packages failed to build:

- mcp-nixos
- mcp-clickhouse
- python314Packages.pylitterbot
- hindsight-api-slim
- oterm
- pdf-mcp
- python314Packages.fastmcp
- powerview
- python313Packages.pylitterbot
- tests.home-assistant-components.litterrobot

  ✅ 21 packages built:

- python314Packages.openapi-pydantic
- python314Packages.pydantic-monty_1
- python314Packages.pydocket
- ha-mcp
- nixpkgs-manual
- python313Packages.fastmcp-slim
- home-assistant-custom-components.ha_mcp_tools
- python314Packages.prefect
- python313Packages.pydantic-monty_1
- python314Packages.ha-mcp
- python314Packages.fastmcp-tasks
- python314Packages.fastmcp-slim
- prefect
- posting
- python313Packages.openapi-pydantic
- python313Packages.pydocket
- python313Packages.fastmcp-tasks
- python313Packages.fastmcp
- python313Packages.ha-mcp
- python313Packages.prefect
- music-assistant

---
### `aarch64-darwin`

  ❌ 5 packages failed to build:

- python314Packages.ha-mcp
- ha-mcp
- python314Packages.pylitterbot
- python313Packages.ha-mcp
- python313Packages.pylitterbot

  ✅ 23 packages built:

- python313Packages.fastmcp-slim
- python314Packages.fastmcp-slim
- python314Packages.pydantic-monty_1
- python313Packages.openapi-pydantic
- python314Packages.openapi-pydantic
- python313Packages.pydantic-monty_1
- python314Packages.pydocket
- python314Packages.fastmcp-tasks
- python314Packages.fastmcp
- mcp-nixos
- mcp-clickhouse
- posting
- python313Packages.pydocket
- powerview
- oterm
- python313Packages.fastmcp-tasks
- pdf-mcp
- python313Packages.fastmcp
- nixpkgs-manual
- python313Packages.prefect
- prefect
- python314Packages.prefect
- hindsight-api-slim

---

python313Packages.pylitterbot
<pre>FAILED tests/test_mcp_tools_settings.py::TestSetPanelLockout::test_raises_runtime_error_on_device_failure - ModuleNotFoundError: No module named &#x27;mcp.server.fastmcp&#x27;. This is mcp 2.x, where FastMCP was renamed to MCPServer (from mcp.server.mcpserver import MCPServer) and other APIs changed; see the migration guide at https://py.sdk.modelcontextprotocol.io/v2/migration/#fastmcp-renamed-to-mcpserver or pin &#x27;mcp&lt;2&#x27; to keep running v1 code.
FAILED tests/test_mcp_tools_settings.py::TestSetPanelLockout::test_locks_panel - ModuleNotFoundError: No module named &#x27;mcp.server.fastmcp&#x27;. This is mcp 2.x, where FastMCP was renamed to MCPServer (from mcp.server.mcpserver import MCPServer) and other APIs changed; see the migration guide at https://py.sdk.modelcontextprotocol.io/v2/migration/#fastmcp-renamed-to-mcpserver or pin &#x27;mcp&lt;2&#x27; to keep running v1 code.
FAILED tests/test_mcp_tools_settings.py::TestSetWaitTime::test_raises_runtime_error_on_device_failure - ModuleNotFoundError: No module named &#x27;mcp.server.fastmcp&#x27;. This is mcp 2.x, where FastMCP was renamed to MCPServer (from mcp.server.mcpserver import MCPServer) and other APIs changed; see the migration guide at https://py.sdk.modelcontextprotocol.io/v2/migration/#fastmcp-renamed-to-mcpserver or pin &#x27;mcp&lt;2&#x27; to keep running v1 code.
FAILED tests/test_mcp_tools_settings.py::TestSetWaitTime::test_sets_wait_time - ModuleNotFoundError: No module named &#x27;mcp.server.fastmcp&#x27;. This is mcp 2.x, where FastMCP was renamed to MCPServer (from mcp.server.mcpserver import MCPServer) and other APIs changed; see the migration guide at https://py.sdk.modelcontextprotocol.io/v2/migration/#fastmcp-renamed-to-mcpserver or pin &#x27;mcp&lt;2&#x27; to keep running v1 code.
FAILED tests/test_mcp_tools_settings.py::TestSetWaitTime::test_rejects_invalid_wait_time - ModuleNotFoundError: No module named &#x27;mcp.server.fastmcp&#x27;. This is mcp 2.x, where FastMCP was renamed to MCPServer (from mcp.server.mcpserver import MCPServer) and other APIs changed; see the migration guide at https://py.sdk.modelcontextprotocol.io/v2/migration/#fastmcp-renamed-to-mcpserver or pin &#x27;mcp&lt;2&#x27; to keep running v1 code.
FAILED tests/test_mcp_tools_settings.py::TestSetWaitTime::test_lr3_rejects_lr4_only_wait_time - ModuleNotFoundError: No module named &#x27;mcp.server.fastmcp&#x27;. This is mcp 2.x, where FastMCP was renamed to MCPServer (from mcp.server.mcpserver import MCPServer) and other APIs changed; see the migration guide at https://py.sdk.modelcontextprotocol.io/v2/migration/#fastmcp-renamed-to-mcpserver or pin &#x27;mcp&lt;2&#x27; to keep running v1 code.
FAILED tests/test_mcp_tools_settings.py::TestSetWaitTime::test_lr4_accepts_lr4_only_wait_time - ModuleNotFoundError: No module named &#x27;mcp.server.fastmcp&#x27;. This is mcp 2.x, where FastMCP was renamed to MCPServer (from mcp.server.mcpserver import MCPServer) and other APIs changed; see the migration guide at https://py.sdk.modelcontextprotocol.io/v2/migration/#fastmcp-renamed-to-mcpserver or pin &#x27;mcp&lt;2&#x27; to keep running v1 code.
FAILED tests/test_mcp_tools_settings.py::TestSetSleepMode::test_raises_runtime_error_on_device_failure - ModuleNotFoundError: No module named &#x27;mcp.server.fastmcp&#x27;. This is mcp 2.x, where FastMCP was renamed to MCPServer (from mcp.server.mcpserver import MCPServer) and other APIs changed; see the migration guide at https://py.sdk.modelcontextprotocol.io/v2/migration/#fastmcp-renamed-to-mcpserver or pin &#x27;mcp&lt;2&#x27; to keep running v1 code.
FAILED tests/test_mcp_tools_settings.py::TestSetSleepMode::test_enables_sleep_mode_with_time - ModuleNotFoundError: No module named &#x27;mcp.server.fastmcp&#x27;. This is mcp 2.x, where FastMCP was renamed to MCPServer (from mcp.server.mcpserver import MCPServer) and other APIs changed; see the migration guide at https://py.sdk.modelcontextprotocol.io/v2/migration/#fastmcp-renamed-to-mcpserver or pin &#x27;mcp&lt;2&#x27; to keep running v1 code.
FAILED tests/test_mcp_tools_settings.py::TestSetSleepMode::test_disables_sleep_mode - ModuleNotFoundError: No module named &#x27;mcp.server.fastmcp&#x27;. This is mcp 2.x, where FastMCP was renamed to MCPServer (from mcp.server.mcpserver import MCPServer) and other APIs changed; see the migration guide at https://py.sdk.modelcontextprotocol.io/v2/migration/#fastmcp-renamed-to-mcpserver or pin &#x27;mcp&lt;2&#x27; to keep running v1 code.
FAILED tests/test_mcp_tools_settings.py::TestSetSleepMode::test_raises_when_enabling_without_start_time - ModuleNotFoundError: No module named &#x27;mcp.server.fastmcp&#x27;. This is mcp 2.x, where FastMCP was renamed to MCPServer (from mcp.server.mcpserver import MCPServer) and other APIs changed; see the migration guide at https://py.sdk.modelcontextprotocol.io/v2/migration/#fastmcp-renamed-to-mcpserver or pin &#x27;mcp&lt;2&#x27; to keep running v1 code.
FAILED tests/test_mcp_tools_settings.py::TestSetSleepMode::test_raises_for_malformed_start_time - ModuleNotFoundError: No module named &#x27;mcp.server.fastmcp&#x27;. This is mcp 2.x, where FastMCP was renamed to MCPServer (from mcp.server.mcpserver import MCPServer) and other APIs changed; see the migration guide at https://py.sdk.modelcontextprotocol.io/v2/migration/#fastmcp-renamed-to-mcpserver or pin &#x27;mcp&lt;2&#x27; to keep running v1 code.
FAILED tests/test_mcp_tools_settings.py::TestSetSleepMode::test_rejects_lr4 - ModuleNotFoundError: No module named &#x27;mcp.server.fastmcp&#x27;. This is mcp 2.x, where FastMCP was renamed to MCPServer (from mcp.server.mcpserver import MCPServer) and other APIs changed; see the migration guide at https://py.sdk.modelcontextprotocol.io/v2/migration/#fastmcp-renamed-to-mcpserver or pin &#x27;mcp&lt;2&#x27; to keep running v1 code.
FAILED tests/test_mcp_tools_status.py::TestGetRobots::test_returns_list_of_robot_summaries - ModuleNotFoundError: No module named &#x27;mcp.server.fastmcp&#x27;. This is mcp 2.x, where FastMCP was renamed to MCPServer (from mcp.server.mcpserver import MCPServer) and other APIs changed; see the migration guide at https://py.sdk.modelcontextprotocol.io/v2/migration/#fastmcp-renamed-to-mcpserver or pin &#x27;mcp&lt;2&#x27; to keep running v1 code.
FAILED tests/test_mcp_tools_status.py::TestGetRobots::test_refreshes_robots_before_returning - ModuleNotFoundError: No module named &#x27;mcp.server.fastmcp&#x27;. This is mcp 2.x, where FastMCP was renamed to MCPServer (from mcp.server.mcpserver import MCPServer) and other APIs changed; see the migration guide at https://py.sdk.modelcontextprotocol.io/v2/migration/#fastmcp-renamed-to-mcpserver or pin &#x27;mcp&lt;2&#x27; to keep running v1 code.
FAILED tests/test_mcp_tools_status.py::TestGetRobotsRefreshStale::test_refresh_stale_true_when_refresh_fails - ModuleNotFoundError: No module named &#x27;mcp.server.fastmcp&#x27;. This is mcp 2.x, where FastMCP was renamed to MCPServer (from mcp.server.mcpserver import MCPServer) and other APIs changed; see the migration guide at https://py.sdk.modelcontextprotocol.io/v2/migration/#fastmcp-renamed-to-mcpserver or pin &#x27;mcp&lt;2&#x27; to keep running v1 code.
FAILED tests/test_mcp_tools_status.py::TestGetRobotsRefreshStale::test_refresh_stale_false_when_refresh_succeeds - ModuleNotFoundError: No module named &#x27;mcp.server.fastmcp&#x27;. This is mcp 2.x, where FastMCP was renamed to MCPServer (from mcp.server.mcpserver import MCPServer) and other APIs changed; see the migration guide at https://py.sdk.modelcontextprotocol.io/v2/migration/#fastmcp-renamed-to-mcpserver or pin &#x27;mcp&lt;2&#x27; to keep running v1 code.
FAILED tests/test_mcp_tools_status.py::TestGetRobotStatus::test_returns_detailed_status - ModuleNotFoundError: No module named &#x27;mcp.server.fastmcp&#x27;. This is mcp 2.x, where FastMCP was renamed to MCPServer (from mcp.server.mcpserver import MCPServer) and other APIs changed; see the migration guide at https://py.sdk.modelcontextprotocol.io/v2/migration/#fastmcp-renamed-to-mcpserver or pin &#x27;mcp&lt;2&#x27; to keep running v1 code.
FAILED tests/test_mcp_tools_status.py::TestGetRobotStatus::test_refreshes_robot_before_returning - ModuleNotFoundError: No module named &#x27;mcp.server.fastmcp&#x27;. This is mcp 2.x, where FastMCP was renamed to MCPServer (from mcp.server.mcpserver import MCPServer) and other APIs changed; see the migration guide at https://py.sdk.modelcontextprotocol.io/v2/migration/#fastmcp-renamed-to-mcpserver or pin &#x27;mcp&lt;2&#x27; to keep running v1 code.
================= 184 failed, 496 passed, 33 warnings in 7.70s =================</pre>

python314Packages.pylitterbot
<pre>FAILED tests/test_mcp_tools_settings.py::TestSetPanelLockout::test_raises_runtime_error_on_device_failure - ModuleNotFoundError: No module named &#x27;mcp.server.fastmcp&#x27;. This is mcp 2.x, where FastMCP was renamed to MCPServer (from mcp.server.mcpserver import MCPServer) and other APIs changed; see the migration guide at https://py.sdk.modelcontextprotocol.io/v2/migration/#fastmcp-renamed-to-mcpserver or pin &#x27;mcp&lt;2&#x27; to keep running v1 code.
FAILED tests/test_mcp_tools_settings.py::TestSetPanelLockout::test_locks_panel - ModuleNotFoundError: No module named &#x27;mcp.server.fastmcp&#x27;. This is mcp 2.x, where FastMCP was renamed to MCPServer (from mcp.server.mcpserver import MCPServer) and other APIs changed; see the migration guide at https://py.sdk.modelcontextprotocol.io/v2/migration/#fastmcp-renamed-to-mcpserver or pin &#x27;mcp&lt;2&#x27; to keep running v1 code.
FAILED tests/test_mcp_tools_settings.py::TestSetWaitTime::test_raises_runtime_error_on_device_failure - ModuleNotFoundError: No module named &#x27;mcp.server.fastmcp&#x27;. This is mcp 2.x, where FastMCP was renamed to MCPServer (from mcp.server.mcpserver import MCPServer) and other APIs changed; see the migration guide at https://py.sdk.modelcontextprotocol.io/v2/migration/#fastmcp-renamed-to-mcpserver or pin &#x27;mcp&lt;2&#x27; to keep running v1 code.
FAILED tests/test_mcp_tools_settings.py::TestSetWaitTime::test_sets_wait_time - ModuleNotFoundError: No module named &#x27;mcp.server.fastmcp&#x27;. This is mcp 2.x, where FastMCP was renamed to MCPServer (from mcp.server.mcpserver import MCPServer) and other APIs changed; see the migration guide at https://py.sdk.modelcontextprotocol.io/v2/migration/#fastmcp-renamed-to-mcpserver or pin &#x27;mcp&lt;2&#x27; to keep running v1 code.
FAILED tests/test_mcp_tools_settings.py::TestSetWaitTime::test_rejects_invalid_wait_time - ModuleNotFoundError: No module named &#x27;mcp.server.fastmcp&#x27;. This is mcp 2.x, where FastMCP was renamed to MCPServer (from mcp.server.mcpserver import MCPServer) and other APIs changed; see the migration guide at https://py.sdk.modelcontextprotocol.io/v2/migration/#fastmcp-renamed-to-mcpserver or pin &#x27;mcp&lt;2&#x27; to keep running v1 code.
FAILED tests/test_mcp_tools_settings.py::TestSetWaitTime::test_lr3_rejects_lr4_only_wait_time - ModuleNotFoundError: No module named &#x27;mcp.server.fastmcp&#x27;. This is mcp 2.x, where FastMCP was renamed to MCPServer (from mcp.server.mcpserver import MCPServer) and other APIs changed; see the migration guide at https://py.sdk.modelcontextprotocol.io/v2/migration/#fastmcp-renamed-to-mcpserver or pin &#x27;mcp&lt;2&#x27; to keep running v1 code.
FAILED tests/test_mcp_tools_settings.py::TestSetWaitTime::test_lr4_accepts_lr4_only_wait_time - ModuleNotFoundError: No module named &#x27;mcp.server.fastmcp&#x27;. This is mcp 2.x, where FastMCP was renamed to MCPServer (from mcp.server.mcpserver import MCPServer) and other APIs changed; see the migration guide at https://py.sdk.modelcontextprotocol.io/v2/migration/#fastmcp-renamed-to-mcpserver or pin &#x27;mcp&lt;2&#x27; to keep running v1 code.
FAILED tests/test_mcp_tools_settings.py::TestSetSleepMode::test_raises_runtime_error_on_device_failure - ModuleNotFoundError: No module named &#x27;mcp.server.fastmcp&#x27;. This is mcp 2.x, where FastMCP was renamed to MCPServer (from mcp.server.mcpserver import MCPServer) and other APIs changed; see the migration guide at https://py.sdk.modelcontextprotocol.io/v2/migration/#fastmcp-renamed-to-mcpserver or pin &#x27;mcp&lt;2&#x27; to keep running v1 code.
FAILED tests/test_mcp_tools_settings.py::TestSetSleepMode::test_enables_sleep_mode_with_time - ModuleNotFoundError: No module named &#x27;mcp.server.fastmcp&#x27;. This is mcp 2.x, where FastMCP was renamed to MCPServer (from mcp.server.mcpserver import MCPServer) and other APIs changed; see the migration guide at https://py.sdk.modelcontextprotocol.io/v2/migration/#fastmcp-renamed-to-mcpserver or pin &#x27;mcp&lt;2&#x27; to keep running v1 code.
FAILED tests/test_mcp_tools_settings.py::TestSetSleepMode::test_disables_sleep_mode - ModuleNotFoundError: No module named &#x27;mcp.server.fastmcp&#x27;. This is mcp 2.x, where FastMCP was renamed to MCPServer (from mcp.server.mcpserver import MCPServer) and other APIs changed; see the migration guide at https://py.sdk.modelcontextprotocol.io/v2/migration/#fastmcp-renamed-to-mcpserver or pin &#x27;mcp&lt;2&#x27; to keep running v1 code.
FAILED tests/test_mcp_tools_settings.py::TestSetSleepMode::test_raises_when_enabling_without_start_time - ModuleNotFoundError: No module named &#x27;mcp.server.fastmcp&#x27;. This is mcp 2.x, where FastMCP was renamed to MCPServer (from mcp.server.mcpserver import MCPServer) and other APIs changed; see the migration guide at https://py.sdk.modelcontextprotocol.io/v2/migration/#fastmcp-renamed-to-mcpserver or pin &#x27;mcp&lt;2&#x27; to keep running v1 code.
FAILED tests/test_mcp_tools_settings.py::TestSetSleepMode::test_raises_for_malformed_start_time - ModuleNotFoundError: No module named &#x27;mcp.server.fastmcp&#x27;. This is mcp 2.x, where FastMCP was renamed to MCPServer (from mcp.server.mcpserver import MCPServer) and other APIs changed; see the migration guide at https://py.sdk.modelcontextprotocol.io/v2/migration/#fastmcp-renamed-to-mcpserver or pin &#x27;mcp&lt;2&#x27; to keep running v1 code.
FAILED tests/test_mcp_tools_settings.py::TestSetSleepMode::test_rejects_lr4 - ModuleNotFoundError: No module named &#x27;mcp.server.fastmcp&#x27;. This is mcp 2.x, where FastMCP was renamed to MCPServer (from mcp.server.mcpserver import MCPServer) and other APIs changed; see the migration guide at https://py.sdk.modelcontextprotocol.io/v2/migration/#fastmcp-renamed-to-mcpserver or pin &#x27;mcp&lt;2&#x27; to keep running v1 code.
FAILED tests/test_mcp_tools_status.py::TestGetRobots::test_returns_list_of_robot_summaries - ModuleNotFoundError: No module named &#x27;mcp.server.fastmcp&#x27;. This is mcp 2.x, where FastMCP was renamed to MCPServer (from mcp.server.mcpserver import MCPServer) and other APIs changed; see the migration guide at https://py.sdk.modelcontextprotocol.io/v2/migration/#fastmcp-renamed-to-mcpserver or pin &#x27;mcp&lt;2&#x27; to keep running v1 code.
FAILED tests/test_mcp_tools_status.py::TestGetRobots::test_refreshes_robots_before_returning - ModuleNotFoundError: No module named &#x27;mcp.server.fastmcp&#x27;. This is mcp 2.x, where FastMCP was renamed to MCPServer (from mcp.server.mcpserver import MCPServer) and other APIs changed; see the migration guide at https://py.sdk.modelcontextprotocol.io/v2/migration/#fastmcp-renamed-to-mcpserver or pin &#x27;mcp&lt;2&#x27; to keep running v1 code.
FAILED tests/test_mcp_tools_status.py::TestGetRobotsRefreshStale::test_refresh_stale_true_when_refresh_fails - ModuleNotFoundError: No module named &#x27;mcp.server.fastmcp&#x27;. This is mcp 2.x, where FastMCP was renamed to MCPServer (from mcp.server.mcpserver import MCPServer) and other APIs changed; see the migration guide at https://py.sdk.modelcontextprotocol.io/v2/migration/#fastmcp-renamed-to-mcpserver or pin &#x27;mcp&lt;2&#x27; to keep running v1 code.
FAILED tests/test_mcp_tools_status.py::TestGetRobotsRefreshStale::test_refresh_stale_false_when_refresh_succeeds - ModuleNotFoundError: No module named &#x27;mcp.server.fastmcp&#x27;. This is mcp 2.x, where FastMCP was renamed to MCPServer (from mcp.server.mcpserver import MCPServer) and other APIs changed; see the migration guide at https://py.sdk.modelcontextprotocol.io/v2/migration/#fastmcp-renamed-to-mcpserver or pin &#x27;mcp&lt;2&#x27; to keep running v1 code.
FAILED tests/test_mcp_tools_status.py::TestGetRobotStatus::test_returns_detailed_status - ModuleNotFoundError: No module named &#x27;mcp.server.fastmcp&#x27;. This is mcp 2.x, where FastMCP was renamed to MCPServer (from mcp.server.mcpserver import MCPServer) and other APIs changed; see the migration guide at https://py.sdk.modelcontextprotocol.io/v2/migration/#fastmcp-renamed-to-mcpserver or pin &#x27;mcp&lt;2&#x27; to keep running v1 code.
FAILED tests/test_mcp_tools_status.py::TestGetRobotStatus::test_refreshes_robot_before_returning - ModuleNotFoundError: No module named &#x27;mcp.server.fastmcp&#x27;. This is mcp 2.x, where FastMCP was renamed to MCPServer (from mcp.server.mcpserver import MCPServer) and other APIs changed; see the migration guide at https://py.sdk.modelcontextprotocol.io/v2/migration/#fastmcp-renamed-to-mcpserver or pin &#x27;mcp&lt;2&#x27; to keep running v1 code.
================= 184 failed, 496 passed, 33 warnings in 7.50s =================</pre>

---

python314Packages.fastmcp
<pre>  /build/source/fastmcp_slim/fastmcp/server/providers/proxy.py:1548: MCPDeprecationWarning: The sampling capability is deprecated as of 2026-07-28 (SEP-2577).
    result = await ctx.session.create_message(  # ty: ignore[deprecated]

tests/server/providers/proxy/test_proxy_client.py::TestProxyClient::test_log_request_with_non_fastmcp_payload[plain string log-plain string log]
tests/server/providers/proxy/test_proxy_client.py::TestProxyClient::test_log_request_with_non_fastmcp_payload[data1-{&quot;message&quot;: &quot;no msg key&quot;, &quot;n&quot;: 1}]
tests/server/providers/proxy/test_proxy_client.py::TestProxyClient::test_log_request_with_non_fastmcp_payload[data2-[&quot;a&quot;, 2]]
tests/server/providers/proxy/test_proxy_client.py::TestProxyClient::test_log_request_with_non_fastmcp_payload[42-42]
  /build/source/tests/server/providers/proxy/test_proxy_client.py:137: MCPDeprecationWarning: The logging capability is deprecated as of 2026-07-28 (SEP-2577).
    await context.session.send_log_message(  # ty: ignore[deprecated]

tests/utilities/json_schema_type/test_generated_classes.py::TestPropertyNamesAreFields::test_other_names_keep_their_field_name[json]
  /nix/store/sqj9n2y7fgmhbvj7883ssib43rjg24h1-python3.14-pydantic-2.13.4/lib/python3.14/site-packages/pydantic/main.py:1828: UserWarning: Field name &quot;json&quot; in &quot;Root&quot; shadows an attribute in parent &quot;BaseModel&quot;
    return meta(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/client/transports/test_memory_transport.py::test_task_teardown_does_not_hang - AssertionError: Client teardown took 2.3s — expected &lt;2s. This usually mean...
FAILED tests/server/transforms/test_search_regex.py::test_search_repeated_alternatives - subprocess.TimeoutExpired: Command &#x27;[&#x27;/nix/store/lq2fsnmg0q3y0vlxn91w8s8wvj...
FAILED tests/server/transforms/test_search_regex.py::test_costly_pattern_stops_within_the_search_budget - subprocess.TimeoutExpired: Command &#x27;[&#x27;/nix/store/lq2fsnmg0q3y0vlxn91w8s8wvj...
= 3 failed, 9755 passed, 17 skipped, 16 xfailed, 151 warnings in 162.73s (0:02:42) =</pre>

python313Packages.pylitterbot
<pre>FAILED tests/test_mcp_tools_settings.py::TestSetPanelLockout::test_raises_runtime_error_on_device_failure - ModuleNotFoundError: No module named &#x27;mcp.server.fastmcp&#x27;. This is mcp 2.x, where FastMCP was renamed to MCPServer (from mcp.server.mcpserver import MCPServer) and other APIs changed; see the migration guide at https://py.sdk.modelcontextprotocol.io/v2/migration/#fastmcp-renamed-to-mcpserver or pin &#x27;mcp&lt;2&#x27; to keep running v1 code.
FAILED tests/test_mcp_tools_settings.py::TestSetPanelLockout::test_locks_panel - ModuleNotFoundError: No module named &#x27;mcp.server.fastmcp&#x27;. This is mcp 2.x, where FastMCP was renamed to MCPServer (from mcp.server.mcpserver import MCPServer) and other APIs changed; see the migration guide at https://py.sdk.modelcontextprotocol.io/v2/migration/#fastmcp-renamed-to-mcpserver or pin &#x27;mcp&lt;2&#x27; to keep running v1 code.
FAILED tests/test_mcp_tools_settings.py::TestSetWaitTime::test_raises_runtime_error_on_device_failure - ModuleNotFoundError: No module named &#x27;mcp.server.fastmcp&#x27;. This is mcp 2.x, where FastMCP was renamed to MCPServer (from mcp.server.mcpserver import MCPServer) and other APIs changed; see the migration guide at https://py.sdk.modelcontextprotocol.io/v2/migration/#fastmcp-renamed-to-mcpserver or pin &#x27;mcp&lt;2&#x27; to keep running v1 code.
FAILED tests/test_mcp_tools_settings.py::TestSetWaitTime::test_sets_wait_time - ModuleNotFoundError: No module named &#x27;mcp.server.fastmcp&#x27;. This is mcp 2.x, where FastMCP was renamed to MCPServer (from mcp.server.mcpserver import MCPServer) and other APIs changed; see the migration guide at https://py.sdk.modelcontextprotocol.io/v2/migration/#fastmcp-renamed-to-mcpserver or pin &#x27;mcp&lt;2&#x27; to keep running v1 code.
FAILED tests/test_mcp_tools_settings.py::TestSetWaitTime::test_rejects_invalid_wait_time - ModuleNotFoundError: No module named &#x27;mcp.server.fastmcp&#x27;. This is mcp 2.x, where FastMCP was renamed to MCPServer (from mcp.server.mcpserver import MCPServer) and other APIs changed; see the migration guide at https://py.sdk.modelcontextprotocol.io/v2/migration/#fastmcp-renamed-to-mcpserver or pin &#x27;mcp&lt;2&#x27; to keep running v1 code.
FAILED tests/test_mcp_tools_settings.py::TestSetWaitTime::test_lr3_rejects_lr4_only_wait_time - ModuleNotFoundError: No module named &#x27;mcp.server.fastmcp&#x27;. This is mcp 2.x, where FastMCP was renamed to MCPServer (from mcp.server.mcpserver import MCPServer) and other APIs changed; see the migration guide at https://py.sdk.modelcontextprotocol.io/v2/migration/#fastmcp-renamed-to-mcpserver or pin &#x27;mcp&lt;2&#x27; to keep running v1 code.
FAILED tests/test_mcp_tools_settings.py::TestSetWaitTime::test_lr4_accepts_lr4_only_wait_time - ModuleNotFoundError: No module named &#x27;mcp.server.fastmcp&#x27;. This is mcp 2.x, where FastMCP was renamed to MCPServer (from mcp.server.mcpserver import MCPServer) and other APIs changed; see the migration guide at https://py.sdk.modelcontextprotocol.io/v2/migration/#fastmcp-renamed-to-mcpserver or pin &#x27;mcp&lt;2&#x27; to keep running v1 code.
FAILED tests/test_mcp_tools_settings.py::TestSetSleepMode::test_raises_runtime_error_on_device_failure - ModuleNotFoundError: No module named &#x27;mcp.server.fastmcp&#x27;. This is mcp 2.x, where FastMCP was renamed to MCPServer (from mcp.server.mcpserver import MCPServer) and other APIs changed; see the migration guide at https://py.sdk.modelcontextprotocol.io/v2/migration/#fastmcp-renamed-to-mcpserver or pin &#x27;mcp&lt;2&#x27; to keep running v1 code.
FAILED tests/test_mcp_tools_settings.py::TestSetSleepMode::test_enables_sleep_mode_with_time - ModuleNotFoundError: No module named &#x27;mcp.server.fastmcp&#x27;. This is mcp 2.x, where FastMCP was renamed to MCPServer (from mcp.server.mcpserver import MCPServer) and other APIs changed; see the migration guide at https://py.sdk.modelcontextprotocol.io/v2/migration/#fastmcp-renamed-to-mcpserver or pin &#x27;mcp&lt;2&#x27; to keep running v1 code.
FAILED tests/test_mcp_tools_settings.py::TestSetSleepMode::test_disables_sleep_mode - ModuleNotFoundError: No module named &#x27;mcp.server.fastmcp&#x27;. This is mcp 2.x, where FastMCP was renamed to MCPServer (from mcp.server.mcpserver import MCPServer) and other APIs changed; see the migration guide at https://py.sdk.modelcontextprotocol.io/v2/migration/#fastmcp-renamed-to-mcpserver or pin &#x27;mcp&lt;2&#x27; to keep running v1 code.
FAILED tests/test_mcp_tools_settings.py::TestSetSleepMode::test_raises_when_enabling_without_start_time - ModuleNotFoundError: No module named &#x27;mcp.server.fastmcp&#x27;. This is mcp 2.x, where FastMCP was renamed to MCPServer (from mcp.server.mcpserver import MCPServer) and other APIs changed; see the migration guide at https://py.sdk.modelcontextprotocol.io/v2/migration/#fastmcp-renamed-to-mcpserver or pin &#x27;mcp&lt;2&#x27; to keep running v1 code.
FAILED tests/test_mcp_tools_settings.py::TestSetSleepMode::test_raises_for_malformed_start_time - ModuleNotFoundError: No module named &#x27;mcp.server.fastmcp&#x27;. This is mcp 2.x, where FastMCP was renamed to MCPServer (from mcp.server.mcpserver import MCPServer) and other APIs changed; see the migration guide at https://py.sdk.modelcontextprotocol.io/v2/migration/#fastmcp-renamed-to-mcpserver or pin &#x27;mcp&lt;2&#x27; to keep running v1 code.
FAILED tests/test_mcp_tools_settings.py::TestSetSleepMode::test_rejects_lr4 - ModuleNotFoundError: No module named &#x27;mcp.server.fastmcp&#x27;. This is mcp 2.x, where FastMCP was renamed to MCPServer (from mcp.server.mcpserver import MCPServer) and other APIs changed; see the migration guide at https://py.sdk.modelcontextprotocol.io/v2/migration/#fastmcp-renamed-to-mcpserver or pin &#x27;mcp&lt;2&#x27; to keep running v1 code.
FAILED tests/test_mcp_tools_status.py::TestGetRobots::test_returns_list_of_robot_summaries - ModuleNotFoundError: No module named &#x27;mcp.server.fastmcp&#x27;. This is mcp 2.x, where FastMCP was renamed to MCPServer (from mcp.server.mcpserver import MCPServer) and other APIs changed; see the migration guide at https://py.sdk.modelcontextprotocol.io/v2/migration/#fastmcp-renamed-to-mcpserver or pin &#x27;mcp&lt;2&#x27; to keep running v1 code.
FAILED tests/test_mcp_tools_status.py::TestGetRobots::test_refreshes_robots_before_returning - ModuleNotFoundError: No module named &#x27;mcp.server.fastmcp&#x27;. This is mcp 2.x, where FastMCP was renamed to MCPServer (from mcp.server.mcpserver import MCPServer) and other APIs changed; see the migration guide at https://py.sdk.modelcontextprotocol.io/v2/migration/#fastmcp-renamed-to-mcpserver or pin &#x27;mcp&lt;2&#x27; to keep running v1 code.
FAILED tests/test_mcp_tools_status.py::TestGetRobotsRefreshStale::test_refresh_stale_true_when_refresh_fails - ModuleNotFoundError: No module named &#x27;mcp.server.fastmcp&#x27;. This is mcp 2.x, where FastMCP was renamed to MCPServer (from mcp.server.mcpserver import MCPServer) and other APIs changed; see the migration guide at https://py.sdk.modelcontextprotocol.io/v2/migration/#fastmcp-renamed-to-mcpserver or pin &#x27;mcp&lt;2&#x27; to keep running v1 code.
FAILED tests/test_mcp_tools_status.py::TestGetRobotsRefreshStale::test_refresh_stale_false_when_refresh_succeeds - ModuleNotFoundError: No module named &#x27;mcp.server.fastmcp&#x27;. This is mcp 2.x, where FastMCP was renamed to MCPServer (from mcp.server.mcpserver import MCPServer) and other APIs changed; see the migration guide at https://py.sdk.modelcontextprotocol.io/v2/migration/#fastmcp-renamed-to-mcpserver or pin &#x27;mcp&lt;2&#x27; to keep running v1 code.
FAILED tests/test_mcp_tools_status.py::TestGetRobotStatus::test_returns_detailed_status - ModuleNotFoundError: No module named &#x27;mcp.server.fastmcp&#x27;. This is mcp 2.x, where FastMCP was renamed to MCPServer (from mcp.server.mcpserver import MCPServer) and other APIs changed; see the migration guide at https://py.sdk.modelcontextprotocol.io/v2/migration/#fastmcp-renamed-to-mcpserver or pin &#x27;mcp&lt;2&#x27; to keep running v1 code.
FAILED tests/test_mcp_tools_status.py::TestGetRobotStatus::test_refreshes_robot_before_returning - ModuleNotFoundError: No module named &#x27;mcp.server.fastmcp&#x27;. This is mcp 2.x, where FastMCP was renamed to MCPServer (from mcp.server.mcpserver import MCPServer) and other APIs changed; see the migration guide at https://py.sdk.modelcontextprotocol.io/v2/migration/#fastmcp-renamed-to-mcpserver or pin &#x27;mcp&lt;2&#x27; to keep running v1 code.
================= 184 failed, 496 passed, 33 warnings in 3.81s =================</pre>

---

Error logs: `aarch64-darwin`

python314Packages.ha-mcp
<pre>=========================== short test summary info ============================
SKIPPED [91] tests/src/unit/_js_harness.py:90: node not installed — install Node.js to run JS behaviour tests
SKIPPED [1] tests/src/unit/test_issue_intake.py:15: Node is unavailable for issue-intake regression tests
SKIPPED [1] tests/src/unit/test_kill_signal_diagnostics.py:280: Linux-only branch
SKIPPED [1] tests/src/unit/test_kill_signal_diagnostics.py:292: Linux-only branch
SKIPPED [1] tests/src/unit/test_kill_signal_diagnostics.py:301: Linux-only branch
SKIPPED [1] tests/src/unit/test_kill_signal_diagnostics.py:323: Linux-only branch
SKIPPED [1] tests/src/unit/test_kill_signal_diagnostics.py:344: Linux-only branch
SKIPPED [1] tests/src/unit/test_kill_signal_diagnostics.py:379: Linux-only branch
SKIPPED [1] tests/src/unit/test_kill_signal_diagnostics.py:425: Linux-only branch
SKIPPED [1] tests/src/unit/test_numpy_version_constraint.py:43: numpy not installed on this platform
FAILED tests/src/unit/test_haos_addon_ha_link_wait.py::test_probe_honors_its_budget_against_a_silent_listener - PermissionError: [Errno 1] Operation not permitted
FAILED tests/src/unit/test_oauth_dcr.py::test_register_404s_when_no_dcr_key_live - PermissionError: [Errno 1] Operation not permitted
FAILED tests/src/unit/test_oauth_dcr.py::test_register_mints_verifiable_client_id - PermissionError: [Errno 1] Operation not permitted
FAILED tests/src/unit/test_oauth_dcr.py::test_register_rejects_bad_redirects - PermissionError: [Errno 1] Operation not permitted
FAILED tests/src/unit/test_oauth_autoapprove.py::test_scoped_authorize_serves_legacy_consent_when_legacy_live - PermissionError: [Errno 1] Operation not permitted
FAILED tests/src/unit/test_oauth_autoapprove.py::test_scoped_authorize_redirects_into_core_when_ha_auth_live - PermissionError: [Errno 1] Operation not permitted
!!!!!!!!!!!!!!!!!!!!!!!!!! stopping after 6 failures !!!!!!!!!!!!!!!!!!!!!!!!!!!
!!!!!!!!!!!! xdist.dsession.Interrupted: stopping after 3 failures !!!!!!!!!!!!!
================= 6 failed, 9950 passed, 100 skipped in 44.14s =================</pre>

ha-mcp
<pre>SKIPPED [84] tests/src/unit/_js_harness.py:90: node not installed — install Node.js to run JS behaviour tests
SKIPPED [1] tests/src/unit/test_issue_intake.py:15: Node is unavailable for issue-intake regression tests
SKIPPED [1] tests/src/unit/test_numpy_version_constraint.py:43: numpy not installed on this platform
SKIPPED [1] tests/src/unit/test_kill_signal_diagnostics.py:280: Linux-only branch
SKIPPED [1] tests/src/unit/test_kill_signal_diagnostics.py:292: Linux-only branch
SKIPPED [1] tests/src/unit/test_kill_signal_diagnostics.py:301: Linux-only branch
SKIPPED [1] tests/src/unit/test_kill_signal_diagnostics.py:323: Linux-only branch
SKIPPED [1] tests/src/unit/test_kill_signal_diagnostics.py:344: Linux-only branch
SKIPPED [1] tests/src/unit/test_kill_signal_diagnostics.py:379: Linux-only branch
SKIPPED [1] tests/src/unit/test_kill_signal_diagnostics.py:425: Linux-only branch
SKIPPED [9] tests/src/unit/test_rendered_scripts_parse.py:52: node not installed — install Node.js to run parse guard
FAILED tests/src/unit/test_haos_addon_ha_link_wait.py::test_probe_honors_its_budget_against_a_silent_listener - PermissionError: [Errno 1] Operation not permitted
FAILED tests/src/unit/test_oauth_dcr.py::test_register_404s_when_no_dcr_key_live - PermissionError: [Errno 1] Operation not permitted
FAILED tests/src/unit/test_oauth_autoapprove.py::test_scoped_authorize_serves_legacy_consent_when_legacy_live - PermissionError: [Errno 1] Operation not permitted
FAILED tests/src/unit/test_oauth_dcr.py::test_register_mints_verifiable_client_id - PermissionError: [Errno 1] Operation not permitted
FAILED tests/src/unit/test_oauth_autoapprove.py::test_scoped_authorize_redirects_into_core_when_ha_auth_live - PermissionError: [Errno 1] Operation not permitted
FAILED tests/src/unit/test_oauth_dcr.py::test_register_rejects_bad_redirects - PermissionError: [Errno 1] Operation not permitted
!!!!!!!!!!!!!!!!!!!!!!!!!! stopping after 6 failures !!!!!!!!!!!!!!!!!!!!!!!!!!!
!!!!!!!!!!!! xdist.dsession.Interrupted: stopping after 3 failures !!!!!!!!!!!!!
================= 6 failed, 9571 passed, 102 skipped in 53.03s =================</pre>

python314Packages.pylitterbot
<pre>FAILED tests/test_mcp_tools_settings.py::TestSetPanelLockout::test_raises_runtime_error_on_device_failure - ModuleNotFoundError: No module named &#x27;mcp.server.fastmcp&#x27;. This is mcp 2.x, where FastMCP was renamed to MCPServer (from mcp.server.mcpserver import MCPServer) and other APIs changed; see the migration guide at https://py.sdk.modelcontextprotocol.io/v2/migration/#fastmcp-renamed-to-mcpserver or pin &#x27;mcp&lt;2&#x27; to keep running v1 code.
FAILED tests/test_mcp_tools_settings.py::TestSetPanelLockout::test_locks_panel - ModuleNotFoundError: No module named &#x27;mcp.server.fastmcp&#x27;. This is mcp 2.x, where FastMCP was renamed to MCPServer (from mcp.server.mcpserver import MCPServer) and other APIs changed; see the migration guide at https://py.sdk.modelcontextprotocol.io/v2/migration/#fastmcp-renamed-to-mcpserver or pin &#x27;mcp&lt;2&#x27; to keep running v1 code.
FAILED tests/test_mcp_tools_settings.py::TestSetWaitTime::test_raises_runtime_error_on_device_failure - ModuleNotFoundError: No module named &#x27;mcp.server.fastmcp&#x27;. This is mcp 2.x, where FastMCP was renamed to MCPServer (from mcp.server.mcpserver import MCPServer) and other APIs changed; see the migration guide at https://py.sdk.modelcontextprotocol.io/v2/migration/#fastmcp-renamed-to-mcpserver or pin &#x27;mcp&lt;2&#x27; to keep running v1 code.
FAILED tests/test_mcp_tools_settings.py::TestSetWaitTime::test_sets_wait_time - ModuleNotFoundError: No module named &#x27;mcp.server.fastmcp&#x27;. This is mcp 2.x, where FastMCP was renamed to MCPServer (from mcp.server.mcpserver import MCPServer) and other APIs changed; see the migration guide at https://py.sdk.modelcontextprotocol.io/v2/migration/#fastmcp-renamed-to-mcpserver or pin &#x27;mcp&lt;2&#x27; to keep running v1 code.
FAILED tests/test_mcp_tools_settings.py::TestSetWaitTime::test_rejects_invalid_wait_time - ModuleNotFoundError: No module named &#x27;mcp.server.fastmcp&#x27;. This is mcp 2.x, where FastMCP was renamed to MCPServer (from mcp.server.mcpserver import MCPServer) and other APIs changed; see the migration guide at https://py.sdk.modelcontextprotocol.io/v2/migration/#fastmcp-renamed-to-mcpserver or pin &#x27;mcp&lt;2&#x27; to keep running v1 code.
FAILED tests/test_mcp_tools_settings.py::TestSetWaitTime::test_lr3_rejects_lr4_only_wait_time - ModuleNotFoundError: No module named &#x27;mcp.server.fastmcp&#x27;. This is mcp 2.x, where FastMCP was renamed to MCPServer (from mcp.server.mcpserver import MCPServer) and other APIs changed; see the migration guide at https://py.sdk.modelcontextprotocol.io/v2/migration/#fastmcp-renamed-to-mcpserver or pin &#x27;mcp&lt;2&#x27; to keep running v1 code.
FAILED tests/test_mcp_tools_settings.py::TestSetWaitTime::test_lr4_accepts_lr4_only_wait_time - ModuleNotFoundError: No module named &#x27;mcp.server.fastmcp&#x27;. This is mcp 2.x, where FastMCP was renamed to MCPServer (from mcp.server.mcpserver import MCPServer) and other APIs changed; see the migration guide at https://py.sdk.modelcontextprotocol.io/v2/migration/#fastmcp-renamed-to-mcpserver or pin &#x27;mcp&lt;2&#x27; to keep running v1 code.
FAILED tests/test_mcp_tools_settings.py::TestSetSleepMode::test_raises_runtime_error_on_device_failure - ModuleNotFoundError: No module named &#x27;mcp.server.fastmcp&#x27;. This is mcp 2.x, where FastMCP was renamed to MCPServer (from mcp.server.mcpserver import MCPServer) and other APIs changed; see the migration guide at https://py.sdk.modelcontextprotocol.io/v2/migration/#fastmcp-renamed-to-mcpserver or pin &#x27;mcp&lt;2&#x27; to keep running v1 code.
FAILED tests/test_mcp_tools_settings.py::TestSetSleepMode::test_enables_sleep_mode_with_time - ModuleNotFoundError: No module named &#x27;mcp.server.fastmcp&#x27;. This is mcp 2.x, where FastMCP was renamed to MCPServer (from mcp.server.mcpserver import MCPServer) and other APIs changed; see the migration guide at https://py.sdk.modelcontextprotocol.io/v2/migration/#fastmcp-renamed-to-mcpserver or pin &#x27;mcp&lt;2&#x27; to keep running v1 code.
FAILED tests/test_mcp_tools_settings.py::TestSetSleepMode::test_disables_sleep_mode - ModuleNotFoundError: No module named &#x27;mcp.server.fastmcp&#x27;. This is mcp 2.x, where FastMCP was renamed to MCPServer (from mcp.server.mcpserver import MCPServer) and other APIs changed; see the migration guide at https://py.sdk.modelcontextprotocol.io/v2/migration/#fastmcp-renamed-to-mcpserver or pin &#x27;mcp&lt;2&#x27; to keep running v1 code.
FAILED tests/test_mcp_tools_settings.py::TestSetSleepMode::test_raises_when_enabling_without_start_time - ModuleNotFoundError: No module named &#x27;mcp.server.fastmcp&#x27;. This is mcp 2.x, where FastMCP was renamed to MCPServer (from mcp.server.mcpserver import MCPServer) and other APIs changed; see the migration guide at https://py.sdk.modelcontextprotocol.io/v2/migration/#fastmcp-renamed-to-mcpserver or pin &#x27;mcp&lt;2&#x27; to keep running v1 code.
FAILED tests/test_mcp_tools_settings.py::TestSetSleepMode::test_raises_for_malformed_start_time - ModuleNotFoundError: No module named &#x27;mcp.server.fastmcp&#x27;. This is mcp 2.x, where FastMCP was renamed to MCPServer (from mcp.server.mcpserver import MCPServer) and other APIs changed; see the migration guide at https://py.sdk.modelcontextprotocol.io/v2/migration/#fastmcp-renamed-to-mcpserver or pin &#x27;mcp&lt;2&#x27; to keep running v1 code.
FAILED tests/test_mcp_tools_settings.py::TestSetSleepMode::test_rejects_lr4 - ModuleNotFoundError: No module named &#x27;mcp.server.fastmcp&#x27;. This is mcp 2.x, where FastMCP was renamed to MCPServer (from mcp.server.mcpserver import MCPServer) and other APIs changed; see the migration guide at https://py.sdk.modelcontextprotocol.io/v2/migration/#fastmcp-renamed-to-mcpserver or pin &#x27;mcp&lt;2&#x27; to keep running v1 code.
FAILED tests/test_mcp_tools_status.py::TestGetRobots::test_returns_list_of_robot_summaries - ModuleNotFoundError: No module named &#x27;mcp.server.fastmcp&#x27;. This is mcp 2.x, where FastMCP was renamed to MCPServer (from mcp.server.mcpserver import MCPServer) and other APIs changed; see the migration guide at https://py.sdk.modelcontextprotocol.io/v2/migration/#fastmcp-renamed-to-mcpserver or pin &#x27;mcp&lt;2&#x27; to keep running v1 code.
FAILED tests/test_mcp_tools_status.py::TestGetRobots::test_refreshes_robots_before_returning - ModuleNotFoundError: No module named &#x27;mcp.server.fastmcp&#x27;. This is mcp 2.x, where FastMCP was renamed to MCPServer (from mcp.server.mcpserver import MCPServer) and other APIs changed; see the migration guide at https://py.sdk.modelcontextprotocol.io/v2/migration/#fastmcp-renamed-to-mcpserver or pin &#x27;mcp&lt;2&#x27; to keep running v1 code.
FAILED tests/test_mcp_tools_status.py::TestGetRobotsRefreshStale::test_refresh_stale_true_when_refresh_fails - ModuleNotFoundError: No module named &#x27;mcp.server.fastmcp&#x27;. This is mcp 2.x, where FastMCP was renamed to MCPServer (from mcp.server.mcpserver import MCPServer) and other APIs changed; see the migration guide at https://py.sdk.modelcontextprotocol.io/v2/migration/#fastmcp-renamed-to-mcpserver or pin &#x27;mcp&lt;2&#x27; to keep running v1 code.
FAILED tests/test_mcp_tools_status.py::TestGetRobotsRefreshStale::test_refresh_stale_false_when_refresh_succeeds - ModuleNotFoundError: No module named &#x27;mcp.server.fastmcp&#x27;. This is mcp 2.x, where FastMCP was renamed to MCPServer (from mcp.server.mcpserver import MCPServer) and other APIs changed; see the migration guide at https://py.sdk.modelcontextprotocol.io/v2/migration/#fastmcp-renamed-to-mcpserver or pin &#x27;mcp&lt;2&#x27; to keep running v1 code.
FAILED tests/test_mcp_tools_status.py::TestGetRobotStatus::test_returns_detailed_status - ModuleNotFoundError: No module named &#x27;mcp.server.fastmcp&#x27;. This is mcp 2.x, where FastMCP was renamed to MCPServer (from mcp.server.mcpserver import MCPServer) and other APIs changed; see the migration guide at https://py.sdk.modelcontextprotocol.io/v2/migration/#fastmcp-renamed-to-mcpserver or pin &#x27;mcp&lt;2&#x27; to keep running v1 code.
FAILED tests/test_mcp_tools_status.py::TestGetRobotStatus::test_refreshes_robot_before_returning - ModuleNotFoundError: No module named &#x27;mcp.server.fastmcp&#x27;. This is mcp 2.x, where FastMCP was renamed to MCPServer (from mcp.server.mcpserver import MCPServer) and other APIs changed; see the migration guide at https://py.sdk.modelcontextprotocol.io/v2/migration/#fastmcp-renamed-to-mcpserver or pin &#x27;mcp&lt;2&#x27; to keep running v1 code.
================ 184 failed, 496 passed, 33 warnings in 11.60s =================</pre>

python313Packages.ha-mcp
<pre>=========================== short test summary info ============================
SKIPPED [84] tests/src/unit/_js_harness.py:90: node not installed — install Node.js to run JS behaviour tests
SKIPPED [1] tests/src/unit/test_issue_intake.py:15: Node is unavailable for issue-intake regression tests
SKIPPED [1] tests/src/unit/test_kill_signal_diagnostics.py:280: Linux-only branch
SKIPPED [1] tests/src/unit/test_kill_signal_diagnostics.py:292: Linux-only branch
SKIPPED [1] tests/src/unit/test_kill_signal_diagnostics.py:301: Linux-only branch
SKIPPED [1] tests/src/unit/test_kill_signal_diagnostics.py:323: Linux-only branch
SKIPPED [1] tests/src/unit/test_kill_signal_diagnostics.py:344: Linux-only branch
SKIPPED [1] tests/src/unit/test_kill_signal_diagnostics.py:379: Linux-only branch
SKIPPED [1] tests/src/unit/test_kill_signal_diagnostics.py:425: Linux-only branch
SKIPPED [1] tests/src/unit/test_numpy_version_constraint.py:43: numpy not installed on this platform
FAILED tests/src/unit/test_haos_addon_ha_link_wait.py::test_probe_honors_its_budget_against_a_silent_listener - PermissionError: [Errno 1] Operation not permitted
FAILED tests/src/unit/test_oauth_autoapprove.py::test_scoped_authorize_serves_legacy_consent_when_legacy_live - PermissionError: [Errno 1] Operation not permitted
FAILED tests/src/unit/test_oauth_autoapprove.py::test_scoped_authorize_redirects_into_core_when_ha_auth_live - PermissionError: [Errno 1] Operation not permitted
FAILED tests/src/unit/test_oauth_autoapprove.py::test_ha_auth_authorize_uses_isolated_cimd_session - PermissionError: [Errno 1] Operation not permitted
FAILED tests/src/unit/test_oauth_redirect_allowlist.py::test_none_mode_refusal_log_is_rate_limited - PermissionError: [Errno 1] Operation not permitted
FAILED tests/src/unit/test_oauth_redirect_allowlist.py::test_none_mode_refuses_an_unlisted_callback_without_redirecting - PermissionError: [Errno 1] Operation not permitted
!!!!!!!!!!!!!!!!!!!!!!!!!! stopping after 6 failures !!!!!!!!!!!!!!!!!!!!!!!!!!!
!!!!!!!!!!!! xdist.dsession.Interrupted: stopping after 3 failures !!!!!!!!!!!!!
============ 6 failed, 8949 passed, 93 skipped in 108.27s (0:01:48) ============</pre>

python313Packages.pylitterbot
<pre>FAILED tests/test_mcp_tools_settings.py::TestSetPanelLockout::test_raises_runtime_error_on_device_failure - ModuleNotFoundError: No module named &#x27;mcp.server.fastmcp&#x27;. This is mcp 2.x, where FastMCP was renamed to MCPServer (from mcp.server.mcpserver import MCPServer) and other APIs changed; see the migration guide at https://py.sdk.modelcontextprotocol.io/v2/migration/#fastmcp-renamed-to-mcpserver or pin &#x27;mcp&lt;2&#x27; to keep running v1 code.
FAILED tests/test_mcp_tools_settings.py::TestSetPanelLockout::test_locks_panel - ModuleNotFoundError: No module named &#x27;mcp.server.fastmcp&#x27;. This is mcp 2.x, where FastMCP was renamed to MCPServer (from mcp.server.mcpserver import MCPServer) and other APIs changed; see the migration guide at https://py.sdk.modelcontextprotocol.io/v2/migration/#fastmcp-renamed-to-mcpserver or pin &#x27;mcp&lt;2&#x27; to keep running v1 code.
FAILED tests/test_mcp_tools_settings.py::TestSetWaitTime::test_raises_runtime_error_on_device_failure - ModuleNotFoundError: No module named &#x27;mcp.server.fastmcp&#x27;. This is mcp 2.x, where FastMCP was renamed to MCPServer (from mcp.server.mcpserver import MCPServer) and other APIs changed; see the migration guide at https://py.sdk.modelcontextprotocol.io/v2/migration/#fastmcp-renamed-to-mcpserver or pin &#x27;mcp&lt;2&#x27; to keep running v1 code.
FAILED tests/test_mcp_tools_settings.py::TestSetWaitTime::test_sets_wait_time - ModuleNotFoundError: No module named &#x27;mcp.server.fastmcp&#x27;. This is mcp 2.x, where FastMCP was renamed to MCPServer (from mcp.server.mcpserver import MCPServer) and other APIs changed; see the migration guide at https://py.sdk.modelcontextprotocol.io/v2/migration/#fastmcp-renamed-to-mcpserver or pin &#x27;mcp&lt;2&#x27; to keep running v1 code.
FAILED tests/test_mcp_tools_settings.py::TestSetWaitTime::test_rejects_invalid_wait_time - ModuleNotFoundError: No module named &#x27;mcp.server.fastmcp&#x27;. This is mcp 2.x, where FastMCP was renamed to MCPServer (from mcp.server.mcpserver import MCPServer) and other APIs changed; see the migration guide at https://py.sdk.modelcontextprotocol.io/v2/migration/#fastmcp-renamed-to-mcpserver or pin &#x27;mcp&lt;2&#x27; to keep running v1 code.
FAILED tests/test_mcp_tools_settings.py::TestSetWaitTime::test_lr3_rejects_lr4_only_wait_time - ModuleNotFoundError: No module named &#x27;mcp.server.fastmcp&#x27;. This is mcp 2.x, where FastMCP was renamed to MCPServer (from mcp.server.mcpserver import MCPServer) and other APIs changed; see the migration guide at https://py.sdk.modelcontextprotocol.io/v2/migration/#fastmcp-renamed-to-mcpserver or pin &#x27;mcp&lt;2&#x27; to keep running v1 code.
FAILED tests/test_mcp_tools_settings.py::TestSetWaitTime::test_lr4_accepts_lr4_only_wait_time - ModuleNotFoundError: No module named &#x27;mcp.server.fastmcp&#x27;. This is mcp 2.x, where FastMCP was renamed to MCPServer (from mcp.server.mcpserver import MCPServer) and other APIs changed; see the migration guide at https://py.sdk.modelcontextprotocol.io/v2/migration/#fastmcp-renamed-to-mcpserver or pin &#x27;mcp&lt;2&#x27; to keep running v1 code.
FAILED tests/test_mcp_tools_settings.py::TestSetSleepMode::test_raises_runtime_error_on_device_failure - ModuleNotFoundError: No module named &#x27;mcp.server.fastmcp&#x27;. This is mcp 2.x, where FastMCP was renamed to MCPServer (from mcp.server.mcpserver import MCPServer) and other APIs changed; see the migration guide at https://py.sdk.modelcontextprotocol.io/v2/migration/#fastmcp-renamed-to-mcpserver or pin &#x27;mcp&lt;2&#x27; to keep running v1 code.
FAILED tests/test_mcp_tools_settings.py::TestSetSleepMode::test_enables_sleep_mode_with_time - ModuleNotFoundError: No module named &#x27;mcp.server.fastmcp&#x27;. This is mcp 2.x, where FastMCP was renamed to MCPServer (from mcp.server.mcpserver import MCPServer) and other APIs changed; see the migration guide at https://py.sdk.modelcontextprotocol.io/v2/migration/#fastmcp-renamed-to-mcpserver or pin &#x27;mcp&lt;2&#x27; to keep running v1 code.
FAILED tests/test_mcp_tools_settings.py::TestSetSleepMode::test_disables_sleep_mode - ModuleNotFoundError: No module named &#x27;mcp.server.fastmcp&#x27;. This is mcp 2.x, where FastMCP was renamed to MCPServer (from mcp.server.mcpserver import MCPServer) and other APIs changed; see the migration guide at https://py.sdk.modelcontextprotocol.io/v2/migration/#fastmcp-renamed-to-mcpserver or pin &#x27;mcp&lt;2&#x27; to keep running v1 code.
FAILED tests/test_mcp_tools_settings.py::TestSetSleepMode::test_raises_when_enabling_without_start_time - ModuleNotFoundError: No module named &#x27;mcp.server.fastmcp&#x27;. This is mcp 2.x, where FastMCP was renamed to MCPServer (from mcp.server.mcpserver import MCPServer) and other APIs changed; see the migration guide at https://py.sdk.modelcontextprotocol.io/v2/migration/#fastmcp-renamed-to-mcpserver or pin &#x27;mcp&lt;2&#x27; to keep running v1 code.
FAILED tests/test_mcp_tools_settings.py::TestSetSleepMode::test_raises_for_malformed_start_time - ModuleNotFoundError: No module named &#x27;mcp.server.fastmcp&#x27;. This is mcp 2.x, where FastMCP was renamed to MCPServer (from mcp.server.mcpserver import MCPServer) and other APIs changed; see the migration guide at https://py.sdk.modelcontextprotocol.io/v2/migration/#fastmcp-renamed-to-mcpserver or pin &#x27;mcp&lt;2&#x27; to keep running v1 code.
FAILED tests/test_mcp_tools_settings.py::TestSetSleepMode::test_rejects_lr4 - ModuleNotFoundError: No module named &#x27;mcp.server.fastmcp&#x27;. This is mcp 2.x, where FastMCP was renamed to MCPServer (from mcp.server.mcpserver import MCPServer) and other APIs changed; see the migration guide at https://py.sdk.modelcontextprotocol.io/v2/migration/#fastmcp-renamed-to-mcpserver or pin &#x27;mcp&lt;2&#x27; to keep running v1 code.
FAILED tests/test_mcp_tools_status.py::TestGetRobots::test_returns_list_of_robot_summaries - ModuleNotFoundError: No module named &#x27;mcp.server.fastmcp&#x27;. This is mcp 2.x, where FastMCP was renamed to MCPServer (from mcp.server.mcpserver import MCPServer) and other APIs changed; see the migration guide at https://py.sdk.modelcontextprotocol.io/v2/migration/#fastmcp-renamed-to-mcpserver or pin &#x27;mcp&lt;2&#x27; to keep running v1 code.
FAILED tests/test_mcp_tools_status.py::TestGetRobots::test_refreshes_robots_before_returning - ModuleNotFoundError: No module named &#x27;mcp.server.fastmcp&#x27;. This is mcp 2.x, where FastMCP was renamed to MCPServer (from mcp.server.mcpserver import MCPServer) and other APIs changed; see the migration guide at https://py.sdk.modelcontextprotocol.io/v2/migration/#fastmcp-renamed-to-mcpserver or pin &#x27;mcp&lt;2&#x27; to keep running v1 code.
FAILED tests/test_mcp_tools_status.py::TestGetRobotsRefreshStale::test_refresh_stale_true_when_refresh_fails - ModuleNotFoundError: No module named &#x27;mcp.server.fastmcp&#x27;. This is mcp 2.x, where FastMCP was renamed to MCPServer (from mcp.server.mcpserver import MCPServer) and other APIs changed; see the migration guide at https://py.sdk.modelcontextprotocol.io/v2/migration/#fastmcp-renamed-to-mcpserver or pin &#x27;mcp&lt;2&#x27; to keep running v1 code.
FAILED tests/test_mcp_tools_status.py::TestGetRobotsRefreshStale::test_refresh_stale_false_when_refresh_succeeds - ModuleNotFoundError: No module named &#x27;mcp.server.fastmcp&#x27;. This is mcp 2.x, where FastMCP was renamed to MCPServer (from mcp.server.mcpserver import MCPServer) and other APIs changed; see the migration guide at https://py.sdk.modelcontextprotocol.io/v2/migration/#fastmcp-renamed-to-mcpserver or pin &#x27;mcp&lt;2&#x27; to keep running v1 code.
FAILED tests/test_mcp_tools_status.py::TestGetRobotStatus::test_returns_detailed_status - ModuleNotFoundError: No module named &#x27;mcp.server.fastmcp&#x27;. This is mcp 2.x, where FastMCP was renamed to MCPServer (from mcp.server.mcpserver import MCPServer) and other APIs changed; see the migration guide at https://py.sdk.modelcontextprotocol.io/v2/migration/#fastmcp-renamed-to-mcpserver or pin &#x27;mcp&lt;2&#x27; to keep running v1 code.
FAILED tests/test_mcp_tools_status.py::TestGetRobotStatus::test_refreshes_robot_before_returning - ModuleNotFoundError: No module named &#x27;mcp.server.fastmcp&#x27;. This is mcp 2.x, where FastMCP was renamed to MCPServer (from mcp.server.mcpserver import MCPServer) and other APIs changed; see the migration guide at https://py.sdk.modelcontextprotocol.io/v2/migration/#fastmcp-renamed-to-mcpserver or pin &#x27;mcp&lt;2&#x27; to keep running v1 code.
================= 184 failed, 496 passed, 33 warnings in 3.63s =================</pre>

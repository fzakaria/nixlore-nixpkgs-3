From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] python3Packages.fastmcp: 3.4.18 -> 4.1.8
Date: Wed, 30 Dec 2026 09:14:52 +0000
Message-ID: <563493.c8216112229@nixpkgs.nixlore.dev>
In-Reply-To: <563493@nixpkgs.nixlore.dev>
References: <563493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563493#issuecomment-8216112229
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230091452.5qnG2mUkQyxzk_tLOvYWBbF_p6Hn-IWYn7hFwk5AMGQ@z>

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 563493`
Commit: `7709add4813b59cdd0ea4f7d9635398d831b1ed3`

---
### `x86_64-linux`

  ⏩ 1 package marked as broken and skipped:

- python315Packages.openapi-pydantic

  ⏩ 1 package blacklisted:

- tests.nixos-functions.nixos-test

  ❌ 3 packages failed to build:

- ha-mcp (python314Packages.ha-mcp)
- home-assistant-custom-components.ha_mcp_tools
- prefect (python314Packages.prefect)

  ✅ 17 packages built:

- python314Packages.fastmcp-slim (python314Packages.fastmcp-slim_4)
- posting
- powerview
- python314Packages.fastmcp (python314Packages.fastmcp_4)
- python314Packages.fastmcp-tasks
- oterm
- python314Packages.fastmcp-slim_3
- mcp-nixos
- mcp-clickhouse
- python314Packages.fastmcp_3
- python314Packages.openapi-pydantic
- python314Packages.py-key-value-aio
- python314Packages.pydocket
- nixpkgs-manual
- pdf-mcp
- robotframework-robocop
- hindsight-api-slim

---
### `aarch64-linux`

  ⏩ 1 package marked as broken and skipped:

- python315Packages.openapi-pydantic

  ⏩ 1 package blacklisted:

- tests.nixos-functions.nixos-test

  ❌ 3 packages failed to build:

- ha-mcp (python314Packages.ha-mcp)
- prefect (python314Packages.prefect)
- home-assistant-custom-components.ha_mcp_tools

  ✅ 17 packages built:

- pdf-mcp
- python314Packages.fastmcp-slim_3
- python314Packages.fastmcp (python314Packages.fastmcp_4)
- mcp-nixos
- robotframework-robocop
- hindsight-api-slim
- mcp-clickhouse
- python314Packages.fastmcp-slim (python314Packages.fastmcp-slim_4)
- powerview
- oterm
- python314Packages.pydocket
- nixpkgs-manual
- python314Packages.openapi-pydantic
- python314Packages.py-key-value-aio
- python314Packages.fastmcp-tasks
- python314Packages.fastmcp_3
- posting

---
### `aarch64-darwin`

  ⏩ 1 package marked as broken and skipped:

- python315Packages.openapi-pydantic

  ❌ 4 packages failed to build:

- ha-mcp (python314Packages.ha-mcp)
- oterm
- hindsight-api-slim
- prefect (python314Packages.prefect)

  ✅ 15 packages built:

- python314Packages.openapi-pydantic
- python314Packages.fastmcp (python314Packages.fastmcp_4)
- posting
- python314Packages.fastmcp-slim (python314Packages.fastmcp-slim_4)
- python314Packages.py-key-value-aio
- python314Packages.fastmcp-tasks
- robotframework-robocop
- python314Packages.fastmcp_3
- mcp-clickhouse
- mcp-nixos
- python314Packages.fastmcp-slim_3
- python314Packages.pydocket
- pdf-mcp
- nixpkgs-manual
- powerview

---

ha-mcp
<pre>ERROR tests/src/unit/test_component_ws_search.py::TestMatchTypeTaxonomy::test_fuzzy_tier_mapping[light.kitchen-exact_id] - AttributeError: &#x27;_CommandSurface&#x27; object has no attribute &#x27;_resolve_registr...
ERROR tests/src/unit/test_component_entity_lookup_contract.py::TestSceneResolverContract::test_collision_domain_narrowing_picks_scene - AttributeError: &#x27;_CommandSurface&#x27; object has no attribute &#x27;_resolve_registr...
ERROR tests/src/unit/test_component_ws_phase2_async.py::TestSearchVisibilityPlacement::test_visibility_excludes_before_counts - AttributeError: &#x27;_CommandSurface&#x27; object has no attribute &#x27;_resolve_registr...
ERROR tests/src/unit/test_component_ws_phase2_async.py::TestSearchVisibilityPlacement::test_empty_visibility_dict_is_noop - AttributeError: &#x27;_CommandSurface&#x27; object has no attribute &#x27;_resolve_registr...
ERROR tests/src/unit/test_component_call_service_context.py::TestSingleCallContext::test_dispatch_carries_connection_user - AttributeError: &#x27;_CommandSurface&#x27; object has no attribute &#x27;vol&#x27;
ERROR tests/src/unit/test_component_ws_phase2_async.py::TestDashboardsDocSearch::test_document_match_title_prefers_registry_metadata - AttributeError: &#x27;_CommandSurface&#x27; object has no attribute &#x27;_lovelace_dashbo...
ERROR tests/src/unit/test_component_entity_lookup_contract.py::TestSceneResolverContract::test_name_derived_entity_id_resolved - AttributeError: &#x27;_CommandSurface&#x27; object has no attribute &#x27;_resolve_registr...
ERROR tests/src/unit/test_component_entity_lookup_contract.py::TestReferenceDataContract::test_targets_are_the_live_registry_ids - AttributeError: &#x27;_CommandSurface&#x27; object has no attribute &#x27;_resolve_registr...
ERROR tests/src/unit/test_component_server_entry_update_contract.py::test_apply_time_merge_preserves_concurrent_change - AttributeError: &#x27;_CommandSurface&#x27; object has no attribute &#x27;SERVER_ENTRY_UPD...
ERROR tests/src/unit/test_component_todo_items.py::test_command_is_admin_gated - AttributeError: &#x27;_CommandSurface&#x27; object has no attribute &#x27;_resolve_registr...
ERROR tests/src/unit/test_component_ws_phase2_async.py::TestDashboardsDocSearch::test_yaml_skipped_counts_default_dashboard - AttributeError: &#x27;_CommandSurface&#x27; object has no attribute &#x27;_lovelace_dashbo...
ERROR tests/src/unit/test_component_ws_logbook.py::test_pre_serialized_result_is_sent_as_bytes - AttributeError: &#x27;_CommandSurface&#x27; object has no attribute &#x27;websocket_api&#x27;
ERROR tests/src/unit/test_component_search_contract.py::test_include_config_false_strips_config_keys - AttributeError: &#x27;_CommandSurface&#x27; object has no attribute &#x27;_resolve_registr...
ERROR tests/src/unit/test_component_ws_phase2_async.py::TestDashboardsDocSearch::test_load_failure_counted_not_swallowed - AttributeError: &#x27;_CommandSurface&#x27; object has no attribute &#x27;_lovelace_dashbo...
ERROR tests/src/unit/test_component_ws_phase2_async.py::TestCallServiceSchema::test_malformed_rejected[bad0] - AttributeError: &#x27;_CommandSurface&#x27; object has no attribute &#x27;vol&#x27;
ERROR tests/src/unit/test_component_readapi_contract.py::TestOverviewSeam::test_overview_assembled_from_real_slices - AttributeError: &#x27;_CommandSurface&#x27; object has no attribute &#x27;_resolve_registr...
FAILED tests/src/unit/test_component_dashboard_get_no_config.py::test_get_dashboard_without_saved_config_is_not_missing - AssertionError: assert &#x27;not_found&#x27; == &#x27;no_config&#x27;
!!!!!!!!!!!!!!!!!!!!!!!!!! stopping after 49 failures !!!!!!!!!!!!!!!!!!!!!!!!!!
!!!!!!!!!!!! xdist.dsession.Interrupted: stopping after 3 failures !!!!!!!!!!!!!
============ 1 failed, 3951 passed, 83 skipped, 48 errors in 32.89s ============</pre>

prefect
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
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
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for prefect-3.9.5-py3-none-any.whl
  - fastapi&lt;0.151,&gt;=0.139.0 not satisfied by version 0.162.0
  - python-dateutil&lt;3.0.0,&gt;=2.8.2 not satisfied by version 4.0.0</pre>

---

ha-mcp
<pre>ERROR tests/src/unit/test_component_todo_items.py::test_command_registered_and_advertised - AttributeError: &#x27;_CommandSurface&#x27; object has no attribute &#x27;_resolve_registr...
ERROR tests/src/unit/test_component_ws_search.py::TestRegistryLookup::test_config_entry_id_returns_all_entities - AttributeError: &#x27;_CommandSurface&#x27; object has no attribute &#x27;_resolve_registr...
ERROR tests/src/unit/test_component_ws_phase2_async.py::TestBulkCallServiceSchema::test_malformed_rejected[bad2] - AttributeError: &#x27;_CommandSurface&#x27; object has no attribute &#x27;vol&#x27;
ERROR tests/src/unit/test_component_ws_phase2_async.py::TestBulkCallServiceSchema::test_malformed_rejected[bad3] - AttributeError: &#x27;_CommandSurface&#x27; object has no attribute &#x27;vol&#x27;
ERROR tests/src/unit/test_component_dashboards_docs.py::test_docs_returns_storage_configs_only - AttributeError: &#x27;_CommandSurface&#x27; object has no attribute &#x27;_lovelace_dashbo...
ERROR tests/src/unit/test_component_ws_search.py::TestRegistryLookup::test_config_entry_id_rows_are_partial_dict_shape - AttributeError: &#x27;_CommandSurface&#x27; object has no attribute &#x27;_resolve_registr...
ERROR tests/src/unit/test_component_search_contract.py::test_yaml_body_withheld_but_matched - AttributeError: &#x27;_CommandSurface&#x27; object has no attribute &#x27;_resolve_registr...
ERROR tests/src/unit/test_component_todo_items.py::test_command_is_admin_gated - AttributeError: &#x27;_CommandSurface&#x27; object has no attribute &#x27;_resolve_registr...
ERROR tests/src/unit/test_component_dashboards_docs.py::test_docs_counts_dashboards_that_fail_to_load - AttributeError: &#x27;_CommandSurface&#x27; object has no attribute &#x27;_lovelace_dashbo...
ERROR tests/src/unit/test_component_search_contract.py::test_include_config_false_strips_config_keys - AttributeError: &#x27;_CommandSurface&#x27; object has no attribute &#x27;_resolve_registr...
ERROR tests/src/unit/test_component_ws_phase2_async.py::TestBulkCallServiceSchema::test_operation_expected_state_optional - AttributeError: &#x27;_CommandSurface&#x27; object has no attribute &#x27;vol&#x27;
ERROR tests/src/unit/test_component_ws_search.py::TestRegistryLookup::test_disabled_entity_included_in_config_entry_scan - AttributeError: &#x27;_CommandSurface&#x27; object has no attribute &#x27;_resolve_registr...
ERROR tests/src/unit/test_component_dashboards_docs.py::test_docs_without_lovelace_is_unavailable - AttributeError: &#x27;_CommandSurface&#x27; object has no attribute &#x27;_lovelace_dashbo...
ERROR tests/src/unit/test_component_automation_client.py::TestCrossSeam::test_server_sends_the_command_the_component_registers - AttributeError: &#x27;_CommandSurface&#x27; object has no attribute &#x27;_resolve_registr...
ERROR tests/src/unit/test_component_automation_config.py::test_command_registered_and_advertised - AttributeError: &#x27;_CommandSurface&#x27; object has no attribute &#x27;_resolve_registr...
ERROR tests/src/unit/test_component_automation_config.py::test_command_is_admin_gated - AttributeError: &#x27;_CommandSurface&#x27; object has no attribute &#x27;_resolve_registr...
ERROR tests/src/unit/test_component_ws_logbook.py::test_pre_serialized_result_is_sent_as_bytes - AttributeError: &#x27;_CommandSurface&#x27; object has no attribute &#x27;websocket_api&#x27;
!!!!!!!!!!!!!!!!!!!!!!!!!! stopping after 18 failures !!!!!!!!!!!!!!!!!!!!!!!!!!
!!!!!!!!!!!! xdist.dsession.Interrupted: stopping after 3 failures !!!!!!!!!!!!!
================= 3563 passed, 83 skipped, 18 errors in 17.79s =================</pre>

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

---

ha-mcp
<pre>1.00s call     tests/src/unit/test_e2e_wait_helpers.py::TestRestFallbackOnHandshakeFailure::test_state_change_rest_returns_none_on_timeout
0.83s call     tests/src/unit/test_advanced_settings_coverage.py::test_env_only_list_has_no_dead_entries
0.67s call     tests/src/unit/test_advanced_settings_coverage.py::test_no_unregistered_direct_env_reads
=========================== short test summary info ============================
SKIPPED [71] tests/src/unit/_js_harness.py:90: node not installed — install Node.js to run JS behaviour tests
SKIPPED [3] tests/src/unit/test_astro_setup_wizard_platforms.py:70: node not installed — install Node.js to run JS behaviour tests
SKIPPED [1] tests/src/unit/test_astro_setup_wizard_platforms.py:92: node not installed — install Node.js to run JS behaviour tests
SKIPPED [1] tests/src/unit/test_astro_setup_wizard_platforms.py:103: node not installed — install Node.js to run JS behaviour tests
SKIPPED [4] tests/src/unit/test_astro_setup_wizard_platforms.py:114: node not installed — install Node.js to run JS behaviour tests
SKIPPED [1] tests/src/unit/test_astro_setup_wizard_platforms.py:135: node not installed — install Node.js to run JS behaviour tests
SKIPPED [1] tests/src/unit/test_astro_setup_wizard_platforms.py:160: node not installed — install Node.js to run JS behaviour tests
ERROR tests/src/unit/test_component_automation_client.py::TestCrossSeam::test_server_sends_the_command_the_component_registers - AttributeError: &#x27;_CommandSurface&#x27; object has no attribute &#x27;_resolve_registr...
ERROR tests/src/unit/test_component_automation_config.py::test_command_registered_and_advertised - AttributeError: &#x27;_CommandSurface&#x27; object has no attribute &#x27;_resolve_registr...
ERROR tests/src/unit/test_embedded_setup.py::TestBringUp::test_start_from_the_access_switch_reaches_the_notification_gate - AttributeError: &lt;MagicMock name=&#x27;mock.issue_registry&#x27; id=&#x27;4509687424&#x27;&gt; has ...
ERROR tests/src/unit/test_embedded_setup.py::TestBringUp::test_legacy_restart_needed_files_repair - AttributeError: &lt;MagicMock name=&#x27;mock.issue_registry&#x27; id=&#x27;4509687424&#x27;&gt; has ...
ERROR tests/src/unit/test_embedded_setup.py::TestBringUp::test_success_starts_registers_and_surfaces - AttributeError: &lt;MagicMock name=&#x27;mock.issue_registry&#x27; id=&#x27;4509687424&#x27;&gt; has ...
FAILED tests/src/unit/test_card_definitions.py::test_describe_answers_while_the_index_is_still_building - TimeoutError
!!!!!!!!!!!!!!!!!!!!!!!!!! stopping after 6 failures !!!!!!!!!!!!!!!!!!!!!!!!!!!
!!!!!!!!!!!! xdist.dsession.Interrupted: stopping after 3 failures !!!!!!!!!!!!!
============ 1 failed, 3745 passed, 82 skipped, 5 errors in 46.46s =============</pre>

prefect
<pre>no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
[ERROR   ] versioningit: NotVCSError: /nix/var/nix/builds/nix-47322-2184353015/source is not in a Git repository
Successfully built prefect-3.9.5-py3-none-any.whl
Finished creating a wheel...
/nix/var/nix/builds/nix-47322-2184353015/source/dist /nix/var/nix/builds/nix-47322-2184353015/source
Unpacking to: unpacked/prefect-3.9.5...OK
Repacking wheel as ./prefect-3.9.5-py3-none-any.whl...OK
/nix/var/nix/builds/nix-47322-2184353015/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for prefect-3.9.5-py3-none-any.whl
  - fastapi&lt;0.151,&gt;=0.139.0 not satisfied by version 0.162.0
  - python-dateutil&lt;3.0.0,&gt;=2.8.2 not satisfied by version 4.0.0</pre>

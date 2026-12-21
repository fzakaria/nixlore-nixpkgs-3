From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages: Update various django related packages
Date: Mon, 21 Dec 2026 22:17:03 +0000
Message-ID: <605723.c7928460504@nixpkgs.nixlore.dev>
In-Reply-To: <605723@nixpkgs.nixlore.dev>
References: <605723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605723#issuecomment-7928460504
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221221703.iH1iVq6lon_as3dk3s-32g0YLXe6Nl4nlwGppy1MD_o@z>

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 605723`
Commit: `2a724061225083b8365c2102f8951c860d123527`

---
### `x86_64-linux`

  ⏩ 2 packages marked as broken and skipped:

- python313Packages.django-ckeditor
- python314Packages.django-ckeditor

  ❌ 6 packages failed to build:

- docling-serve
- python314Packages.docling-serve
- pretalx
- python314Packages.docling-jobkit
- python313Packages.docling-jobkit
- python313Packages.docling-serve

  ✅ 63 packages built:

- litellm
- netbox (netbox_4_7)
- netboxPlugins.netbox-attachments
- netboxPlugins.netbox-contract
- netboxPlugins.netbox-data-flows
- netboxPlugins.netbox-custom-objects
- netboxPlugins.netbox-diode
- netboxPlugins.netbox-bgp
- inventree
- netboxPlugins.netbox-cable-labels
- netboxPlugins.netbox-interface-synchronization
- netboxPlugins.netbox-floorplan-plugin
- netboxPlugins.netbox-inventory
- netboxPlugins.netbox-lifecycle
- netboxPlugins.netbox-lists
- netboxPlugins.netbox-notices
- netboxPlugins.netbox-peering-manager
- netboxPlugins.netbox-plugin-prometheus-sd
- netboxPlugins.netbox-qrcode
- netboxPlugins.netbox-documents
- netboxPlugins.netbox-rir-manager
- netboxPlugins.netbox-routing
- netboxPlugins.netbox-secrets
- netboxPlugins.netbox-security
- netboxPlugins.netbox-reorder-rack
- netboxPlugins.netbox-sqids
- netboxPlugins.netbox-wdm
- netboxPlugins.netbox-topology-views
- netboxPlugins.netbox-napalm-plugin
- netboxPlugins.netbox-facts
- froide-govplan
- netboxPlugins.netbox-config-backup
- netboxPlugins.netbox-fms
- python313Packages.django-i18nfield
- python313Packages.django-js-asset
- peering-manager
- python313Packages.django-rq
- python313Packages.django-tasks
- python313Packages.modelsearch
- python313Packages.rq
- python313Packages.rq-scheduler
- python313Packages.django-minify-html
- python313Packages.wagtail
- python313Packages.django-mptt
- python313Packages.wagtail-localize
- python313Packages.wagtail-factories
- python314Packages.django-js-asset
- python314Packages.django-minify-html
- python314Packages.django-i18nfield
- python314Packages.django-mptt
- python314Packages.django-rq
- python314Packages.django-tasks
- python314Packages.modelsearch
- python314Packages.rq
- python314Packages.rq-scheduler
- python314Packages.wagtail
- python313Packages.wagtail-modeladmin
- python314Packages.wagtail-localize
- python314Packages.wagtail-modeladmin
- recon-ng
- python314Packages.wagtail-factories
- romm
- pretix

---

Error logs: `x86_64-linux`

pretalx
<pre>adding &#x27;pretalx/submission/validators/track.py&#x27;
adding &#x27;pretalx/submission/validators/type.py&#x27;
adding &#x27;pretalx-2026.2.1.dist-info/licenses/LICENSE&#x27;
adding &#x27;pretalx-2026.2.1.dist-info/METADATA&#x27;
adding &#x27;pretalx-2026.2.1.dist-info/WHEEL&#x27;
adding &#x27;pretalx-2026.2.1.dist-info/top_level.txt&#x27;
adding &#x27;pretalx-2026.2.1.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built pretalx-2026.2.1-py3-none-any.whl
Finished creating a wheel...
~/source/dist ~/source
Unpacking to: unpacked/pretalx-2026.2.1...OK
Repacking wheel as ./pretalx-2026.2.1-py3-none-any.whl...OK
~/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;pythonRuntimeDepsCheckHook&quot;}
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for pretalx-2026.2.1-py3-none-any.whl
  - django-minify-html~=1.14.0 not satisfied by version 1.15.1</pre>

python314Packages.docling-jobkit
<pre>PASSED tests/test_table_structure_presets.py::test_legacy_fields_with_non_default_values_skip_preset
PASSED tests/test_table_structure_presets.py::test_preset_with_legacy_fields
PASSED tests/test_table_structure_presets.py::test_legacy_override_inherits_default_preset
PASSED tests/test_table_structure_presets.py::test_legacy_path_with_unknown_default_preset_raises
PASSED tests/test_table_structure_presets.py::test_default_legacy_fields_dont_pass_parameters
SKIPPED [1] tests/test_ray_dispatcher_hardening.py:12: Skipping Ray tests in CI
SKIPPED [1] tests/test_ray_failure_outcomes.py:10: Skipping Ray tests in CI
SKIPPED [1] tests/test_ray_orchestrator.py:16: Skipping Ray integration tests in CI
SKIPPED [1] tests/test_ray_pubsub_resilience.py:20: Skipping Ray tests in CI
SKIPPED [1] tests/test_ray_serve_attach.py:19: Skipping Ray tests in CI
SKIPPED [1] tests/test_source_processor_count_documents.py:18: Skipping Ray tests in CI
SKIPPED [1] tests/test_ray_invalid_queued_task.py:117: Skipping Ray tests in CI
SKIPPED [1] tests/test_s3_source_processor.py:63: MinIO is not running at 127.0.0.1:9000
SKIPPED [1] tests/test_s3_source_processor.py:264: MinIO is not running at 127.0.0.1:9000
SKIPPED [1] tests/test_s3_source_processor.py:297: MinIO is not running at 127.0.0.1:9000
FAILED tests/test_rq_orchestrator.py::test_clear_converters_clears_worker_cache - AssertionError: Worker converter cache should be empty after clear_converters
assert 1 == 0
 +  where 1 = CacheInfo(hits=0, misses=1, maxsize=2, currsize=1).currsize
=== 1 failed, 600 passed, 10 skipped, 25 deselected, 2437 warnings in 40.57s ===
&lt;sys&gt;:0: DeprecationWarning: builtin type swigvarlink has no __module__ attribute</pre>

python313Packages.docling-jobkit
<pre>PASSED tests/test_table_structure_presets.py::test_legacy_fields_with_non_default_values_skip_preset
PASSED tests/test_table_structure_presets.py::test_preset_with_legacy_fields
PASSED tests/test_table_structure_presets.py::test_legacy_override_inherits_default_preset
PASSED tests/test_table_structure_presets.py::test_legacy_path_with_unknown_default_preset_raises
PASSED tests/test_table_structure_presets.py::test_default_legacy_fields_dont_pass_parameters
SKIPPED [1] tests/test_ray_dispatcher_hardening.py:12: Skipping Ray tests in CI
SKIPPED [1] tests/test_ray_failure_outcomes.py:10: Skipping Ray tests in CI
SKIPPED [1] tests/test_ray_orchestrator.py:16: Skipping Ray integration tests in CI
SKIPPED [1] tests/test_ray_pubsub_resilience.py:20: Skipping Ray tests in CI
SKIPPED [1] tests/test_ray_serve_attach.py:19: Skipping Ray tests in CI
SKIPPED [1] tests/test_source_processor_count_documents.py:18: Skipping Ray tests in CI
SKIPPED [1] tests/test_ray_invalid_queued_task.py:117: Skipping Ray tests in CI
SKIPPED [1] tests/test_s3_source_processor.py:63: MinIO is not running at 127.0.0.1:9000
SKIPPED [1] tests/test_s3_source_processor.py:264: MinIO is not running at 127.0.0.1:9000
SKIPPED [1] tests/test_s3_source_processor.py:297: MinIO is not running at 127.0.0.1:9000
FAILED tests/test_rq_orchestrator.py::test_clear_converters_clears_worker_cache - AssertionError: Worker converter cache should be empty after clear_converters
assert 1 == 0
 +  where 1 = CacheInfo(hits=0, misses=1, maxsize=2, currsize=1).currsize
=== 1 failed, 600 passed, 10 skipped, 25 deselected, 2437 warnings in 25.15s ===
&lt;sys&gt;:0: DeprecationWarning: builtin type swigvarlink has no __module__ attribute</pre>

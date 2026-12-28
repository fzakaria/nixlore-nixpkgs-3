From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages: update html5tagger to 2.0.0 and tracerite to 2.6.5
Date: Mon, 28 Dec 2026 05:39:15 +0000
Message-ID: <608347.c8140499644@nixpkgs.nixlore.dev>
In-Reply-To: <608347@nixpkgs.nixlore.dev>
References: <608347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608347#issuecomment-8140499644
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 608347`
Commit: `520ee48cf7f5f0aea98ee2adb45c824034b1ecd6`

---
### `x86_64-linux`

  ⏩ 1 package blacklisted:

- tests.nixos-functions.nixos-test

  ❌ 3 packages failed to build:

- lasuite-drive
- lasuite-docs
- python314Packages.kserve

  ✅ 56 packages built:

- dyndnsc
- netboxPlugins.netbox-bgp
- netboxPlugins.netbox-cable-labels
- netboxPlugins.netbox-config-backup
- netboxPlugins.netbox-contract
- netboxPlugins.netbox-custom-objects
- netboxPlugins.netbox-data-flows
- netboxPlugins.netbox-diode
- netboxPlugins.netbox-documents
- netboxPlugins.netbox-facts
- netboxPlugins.netbox-floorplan-plugin
- netboxPlugins.netbox-fms
- netboxPlugins.netbox-interface-synchronization
- netboxPlugins.netbox-inventory
- netboxPlugins.netbox-lifecycle
- netboxPlugins.netbox-lists
- netboxPlugins.netbox-napalm-plugin
- netboxPlugins.netbox-notices
- netboxPlugins.netbox-peering-manager
- netboxPlugins.netbox-plugin-prometheus-sd
- netboxPlugins.netbox-qrcode
- netboxPlugins.netbox-reorder-rack
- netboxPlugins.netbox-rir-manager
- netboxPlugins.netbox-routing
- netboxPlugins.netbox-secrets
- netboxPlugins.netbox-security
- netboxPlugins.netbox-sqids
- netboxPlugins.netbox-topology-views
- netboxPlugins.netbox-wdm
- netbox (netbox_4_7)
- python314Packages.cloudevents
- netboxPlugins.netbox-attachments
- python314Packages.cross-web
- python314Packages.dockerflow
- python314Packages.elastic-apm
- python314Packages.html5tagger
- python314Packages.json-logging
- python314Packages.functions-framework
- lasuite-meet
- python314Packages.sanic
- python314Packages.sanic-auth
- python314Packages.sanic-testing
- python314Packages.sanic-ext
- python314Packages.sanic-cors
- python314Packages.pyshacl
- python314Packages.shacl2code
- python314Packages.spdx3-validate
- python314Packages.spdx-python-model
- python314Packages.tracerite
- nixpkgs-manual
- python315Packages.html5tagger
- sbom-cve-check
- python314Packages.strawberry-graphql-django
- python314Packages.strawberry-graphql
- python314Packages.slack-bolt
- python315Packages.tracerite

---

lasuite-docs
<pre>stripping (with command strip and flags -S -p) in /nix/store/2psgvc4pfabjpjwhwry72x8cs1qwxs9p-lasuite-docs-6.2.0/lib /nix/store/2psgvc4pfabjpjwhwry72x8cs1qwxs9p-lasuite-docs-6.2.0/bin
Rewriting #! /nix/store/q76h188d5hfmxkqxkavljz0vl482sq7p-bash-5.3p20/bin/bash -e to #!/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11
Rewriting #!/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11/bin/python to #!/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11
wrapping `/nix/store/2psgvc4pfabjpjwhwry72x8cs1qwxs9p-lasuite-docs-6.2.0/bin/.manage.py&#x27;...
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

python314Packages.kserve
<pre>        ********************************************************************************
        Please consider removing the following classifiers in favor of a SPDX license expression:

        License :: OSI Approved :: Apache Software License

        See https://packaging.python.org/en/latest/guides/writing-pyproject-toml/#license for details.
        ********************************************************************************

!!
Successfully built kserve-0.21.0-py3-none-any.whl
Finished creating a wheel...
/build/source/python/kserve/dist /build/source/python/kserve
Unpacking to: unpacked/kserve-0.21.0...OK
Repacking wheel as ./kserve-0.21.0-py3-none-any.whl...OK
/build/source/python/kserve
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for kserve-0.21.0-py3-none-any.whl
  - python-dateutil&lt;3.0.0,&gt;=2.8.0 not satisfied by version 4.0.0</pre>

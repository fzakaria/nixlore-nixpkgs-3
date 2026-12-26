From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.qrcode: 8.2 -> 8.3.1
Date: Sat, 26 Dec 2026 18:41:35 +0000
Message-ID: <607676.c8100474707@nixpkgs.nixlore.dev>
In-Reply-To: <607676@nixpkgs.nixlore.dev>
References: <607676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607676#issuecomment-8100474707
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261226184135.cwsoXEvGG1i2hApodIGCwdXFEUFhG0chUtKeav4pYbs@z>

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 607676`
Commit: `80a60fef044e3f39d5258a0a4917a9dfd5ed4711`

---
### `x86_64-linux`

  ⏩ 4 packages marked as broken and skipped:

- electron-cash
- electrum-ltc
- electrum-grs
- mautrix-telegram

  ⏩ 3 packages blacklisted:

- tests.writers.data.json
- tests.writers.data.yaml
- tests.writers.data.toml

  ❌ 43 packages failed to build:

- canaille
- btcli (python314Packages.bittensor)
- calibre-web
- blockstream-electrs
- electrum
- devtoolbox
- keeper-commander
- docling-serve (python314Packages.docling-serve)
- cai
- maigret
- glitchtip
- litellm
- kirocrew
- home-assistant-custom-components.opendisplay
- authentik
- froide-govplan
- inventree
- froide
- open-terminal
- pacu
- lasuite-docs
- powerdns-admin
- lasuite-drive
- python314Packages.flask-security
- python314Packages.drf-standardized-errors
- newelle
- peering-manager
- pgadmin4-desktopmode
- pgadmin4
- sendspin (python314Packages.sendspin)
- python314Packages.llama-index-readers-s3
- python314Packages.llama-index-readers-file
- rayforge
- scantpaper
- sideband
- sylkserver
- open-webui
- typ2docx
- vastai
- tocpdf
- python314Packages.unstructured
- weblate
- unstructured-api

  ✅ 203 packages built:

- arubaotp-seed-extractor
- blocksat-cli (python314Packages.blocksat-cli)
- buildbot-worker (buildbotPackages.buildbot-worker)
- cewler
- buildbot (buildbotPackages.buildbot)
- bili-live-tool
- buildbot-ui (buildbotPackages.buildbot-ui)
- buildbot-full (buildbotPackages.buildbot-full)
- basalt-llm
- cobang
- better-control
- comic-mandown
- diffoscopeMinimal
- freeipa
- gigalixir
- git-credential-aol
- git-credential-email
- git-credential-gmail
- git-credential-outlook
- git-credential-yahoo
- git-msgraph
- git-protonmail
- bambuddy
- gnome-keysign
- docling (python314Packages.docling)
- fdroidserver
- datalad (python314Packages.datalad)
- git-annex (haskellPackages.git-annex)
- git-annex-metadata-gui
- komikku
- datalad-gooey (python314Packages.datalad-gooey)
- gajim
- lyto
- magic-wormhole (python314Packages.magic-wormhole)
- dispatcharr
- md2pdf
- mdbook-pdf-outline
- lxmf
- mailmanPackages.postorius
- home-assistant-custom-components.waste_collection_schedule
- mailman-web (mailmanPackages.web)
- mailmanPackages.hyperkitty
- diffoscope
- lasuite-meet
- netboxPlugins.netbox-attachments
- netboxPlugins.netbox-lifecycle
- faugus-launcher
- mealie
- netboxPlugins.netbox-bgp
- netboxPlugins.netbox-peering-manager
- netboxPlugins.netbox-plugin-prometheus-sd
- netboxPlugins.netbox-qrcode
- netboxPlugins.netbox-reorder-rack
- netboxPlugins.netbox-napalm-plugin
- netboxPlugins.netbox-routing
- netboxPlugins.netbox-rir-manager
- netboxPlugins.netbox-secrets
- netboxPlugins.netbox-security
- netboxPlugins.netbox-topology-views
- netboxPlugins.netbox-sqids
- netbox (netbox_4_7)
- netboxPlugins.netbox-wdm
- nomadnet (python314Packages.nomadnet)
- ocrmypdf (python314Packages.ocrmypdf)
- onionshare
- onionshare-gui
- netboxPlugins.netbox-config-backup
- paperless-asn-qr-codes
- netboxPlugins.netbox-contract
- netboxPlugins.netbox-diode
- pdfposter
- netboxPlugins.netbox-data-flows
- pdfding
- netboxPlugins.netbox-fms
- posteid-seed-extractor
- netboxPlugins.netbox-documents
- netboxPlugins.netbox-floorplan-plugin
- python314Packages.autobahn
- netboxPlugins.netbox-facts
- python314Packages.borb
- python314Packages.borb_2
- pyhanko-cli
- python314Packages.channels
- python314Packages.camelot
- python314Packages.comicon
- python314Packages.daphne
- python314Packages.channels-redis
- netboxPlugins.netbox-interface-synchronization
- python314Packages.datalad-core
- parsedmarc (python314Packages.parsedmarc)
- netboxPlugins.netbox-inventory
- python314Packages.dj-rest-auth
- python314Packages.django-mailman3
- python314Packages.django-mfa3
- python314Packages.django-otp
- python314Packages.django-allauth
- python314Packages.django-otp-webauthn
- python314Packages.django-two-factor-auth
- netboxPlugins.netbox-cable-labels
- python314Packages.django-structlog
- python314Packages.django-filingcabinet
- netboxPlugins.netbox-notices
- python314Packages.drafthorse
- python314Packages.datalad-next
- python314Packages.drf-spectacular
- python314Packages.extract-msg
- netboxPlugins.netbox-lists
- python314Packages.html2pdf4doc
- netboxPlugins.netbox-custom-objects
- python314Packages.heudiconv
- python314Packages.fpdf2
- python314Packages.lxmf
- python314Packages.magic-wormhole-mailbox-server
- python314Packages.magic-wormhole-transit-relay
- python314Packages.mail-parser
- python314Packages.md2pdf
- python314Packages.mandown
- python314Packages.mailsuite
- python314Packages.lxst
- python314Packages.odl-renderer
- python314Packages.docling-mcp
- python314Packages.pypdf
- python314Packages.pyhanko
- python314Packages.qrcode
- python314Packages.qrcode-terminal
- python314Packages.python-escpos
- ratarmount (python314Packages.ratarmount)
- python314Packages.reportlab-qrcode
- python314Packages.ratarmountcore
- python314Packages.pymisp
- python314Packages.git-annex-adapter
- python314Packages.strawberry-graphql
- python314Packages.unstructured-client
- python314Packages.docling-slim
- python314Packages.strawberry-graphql-django
- xml2rfc (python314Packages.xml2rfc)
- python314Packages.xhtml2pdf
- portprotonqt
- python314Packages.opensfm
- pretalx
- python315Packages.git-annex-adapter
- python314Packages.qcodes-contrib-drivers
- python315Packages.borb_2
- python315Packages.qrcode-terminal
- python315Packages.reportlab-qrcode
- pretix
- qr-backup
- python315Packages.borb
- python315Packages.blocksat-cli
- render50
- reticulated
- python314Packages.docling-jobkit
- python315Packages.qrcode
- python315Packages.comicon
- python315Packages.drafthorse
- python315Packages.xml2rfc
- python315Packages.extract-msg
- python314Packages.llama-index-readers-docling
- python315Packages.mail-parser
- python315Packages.mandown
- python315Packages.pypdf
- social-engineer-toolkit
- python315Packages.python-escpos
- strictdoc
- sasview
- rns
- tests.replaceVars.replaceVars.succeeds
- tests.substitute.legacyVar
- tests.substitute.substitutions
- tests.testers.testEqualContents.emptyFileAndDir
- tests.testers.testEqualContents.equalDir
- tests.testers.testEqualContents.equalExe
- tests.testers.testEqualContents.fileDiff
- tests.testers.testEqualContents.fileMissing
- tests.testers.testEqualContents.nonExistentPath
- tests.testers.testEqualContents.unequalExe
- tests.testers.testEqualContents.unequalExeInDir
- tests.trivial-builders.symlinkJoin.symlinkJoin
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths-skip-missing
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths-skip-not-directories
- tests.trivial-builders.symlinkJoin.symlinkJoin-structured-attrs
- tests.dotnet.final-attrs.output-matches-const
- tests.dotnet.final-attrs.override-has-no-effect
- paperless-ngx
- tests.dotnet.final-attrs.check-output
- tests.dotnet.final-attrs.override-modifies-output
- tests.dotnet.structured-attrs.check-output
- tests.replaceVars.replaceVarsWith.succeeds
- xnlinkfinder
- xsser
- tests.replaceVars.replaceVars.succeeds-with-exemption
- warpinator
- tests.dotnet.use-dotnet-from-env.fallback
- tests.dotnet.use-dotnet-from-env.use-dotnet-path-env
- tests.dotnet.use-dotnet-from-env.use-dotnet-root-env
- tests.replaceVars.replaceVarsWith.succeeds-with-exemption
- tests.substitute.legacySingleArg
- python314Packages.otter-grader
- tests.substitute.legacySingleReplace
- tests.substitute.legacyString
- tandoor-recipes
- umap

---

Error logs: `x86_64-linux`

keeper-commander
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing versionCheckPhase
Successfully managed to find version 18.2.0 in the output of the command /nix/store/1vm70x91ixhqghp522fw8c7pb5l47yzz-keeper-commander-18.2.0/bin/keeper --version
Keeper Commander, version 18.2.0
Finished versionCheckPhase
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
No package metadata was found for keeper-commander
This usually means that the derivation&#x27;s pname does not correspond to the project name, as found on PyPI, in pyproject.toml, or in setup.{py,cfg}.
Use the normalized name for the derivation&#x27;s pname and its attribute name in python3Packages.
See https://packaging.python.org/en/latest/specifications/name-normalization/.</pre>

cai
<pre>Running phase: installCheckPhase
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
Check whether the following modules can be imported: cai
Running phase: pythonMetadataCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonMetadataCheckPhase&quot; }
Executing pythonMetadataCheckPhase
No package metadata was found for cai
This usually means that the derivation&#x27;s pname does not correspond to the project name, as found on PyPI, in pyproject.toml, or in setup.{py,cfg}.
Use the normalized name for the derivation&#x27;s pname and its attribute name in python3Packages.
See https://packaging.python.org/en/latest/specifications/name-normalization/.</pre>

home-assistant-custom-components.opendisplay
<pre>1 snapshot failed.
=========================== short test summary info ============================
FAILED tests/test_diagnostics.py::test_diagnostics - AssertionError: assert [+ received] == [- snapshot]
FAILED tests/test_services.py::test_upload_image_remote_url - TypeError: tone must be a number from 0.0 to 1.0, got &#x27;auto&#x27;
FAILED tests/test_services.py::test_upload_image_ble_error - TypeError: tone must be a number from 0.0 to 1.0, got &#x27;auto&#x27;
FAILED tests/test_services.py::test_upload_image_entity_snapshot[camera-camera.front_door] - TypeError: tone must be a number from 0.0 to 1.0, got &#x27;auto&#x27;
FAILED tests/test_services.py::test_upload_image_entity_snapshot[image-image.tag_content] - TypeError: tone must be a number from 0.0 to 1.0, got &#x27;auto&#x27;
FAILED tests/test_services.py::test_upload_image_cancels_previous_task - TypeError: tone must be a number from 0.0 to 1.0, got &#x27;auto&#x27;
FAILED tests/test_services.py::test_upload_image_with_encryption_key - TypeError: tone must be a number from 0.0 to 1.0, got &#x27;auto&#x27;
FAILED tests/test_services.py::test_upload_image_auth_error[exception0] - TypeError: tone must be a number from 0.0 to 1.0, got &#x27;auto&#x27;
FAILED tests/test_services.py::test_upload_image_auth_error[exception1] - TypeError: tone must be a number from 0.0 to 1.0, got &#x27;auto&#x27;
FAILED tests/test_services.py::test_upload_image_invalid_encryption_key_format - TypeError: tone must be a number from 0.0 to 1.0, got &#x27;auto&#x27;
FAILED tests/test_services.py::test_drawcustom_renders_and_uploads - TypeError: tone must be a number from 0.0 to 1.0, got &#x27;auto&#x27;
FAILED tests/test_services.py::test_upload_image_refine_dithering[default_off] - TypeError: tone must be a number from 0.0 to 1.0, got &#x27;auto&#x27;
FAILED tests/test_services.py::test_upload_image_refine_dithering[enabled] - TypeError: tone must be a number from 0.0 to 1.0, got &#x27;auto&#x27;
FAILED tests/test_services.py::test_drawcustom_refine_dithering[default_off] - TypeError: tone must be a number from 0.0 to 1.0, got &#x27;auto&#x27;
FAILED tests/test_services.py::test_drawcustom_refine_dithering[enabled] - TypeError: tone must be a number from 0.0 to 1.0, got &#x27;auto&#x27;
FAILED tests/test_services.py::test_drawcustom_reports_every_failed_target - TypeError: tone must be a number from 0.0 to 1.0, got &#x27;auto&#x27;
FAILED tests/test_services.py::test_drawcustom_transposes_the_canvas_for_a_rotated_panel - TypeError: tone must be a number from 0.0 to 1.0, got &#x27;auto&#x27;
==== 17 failed, 226 passed, 2 deselected, 248 warnings in 201.64s (0:03:21) ====</pre>

inventree
<pre>    import common.serializers
  File &quot;/nix/store/a94fyglc3rj7a8lfxc96fljwzmbl7yc2-inventree-1.7.6/lib/inventree/src/backend/InvenTree/common/serializers.py&quot;, line 27, in &lt;module&gt;
    from InvenTree.mixins import DataImportExportSerializerMixin
  File &quot;/nix/store/a94fyglc3rj7a8lfxc96fljwzmbl7yc2-inventree-1.7.6/lib/inventree/src/backend/InvenTree/InvenTree/mixins.py&quot;, line 3, in &lt;module&gt;
    from rest_framework import generics, mixins, status
  File &quot;/nix/store/2nx2lngcm899rmq6nh1mspi1qqkmqq01-python3.14-djangorestframework-3.18.3/lib/python3.14/site-packages/rest_framework/generics.py&quot;, line 9, in &lt;module&gt;
    from rest_framework import mixins, views
  File &quot;/nix/store/2nx2lngcm899rmq6nh1mspi1qqkmqq01-python3.14-djangorestframework-3.18.3/lib/python3.14/site-packages/rest_framework/views.py&quot;, line 18, in &lt;module&gt;
    from rest_framework.schemas import DefaultSchema
  File &quot;/nix/store/2nx2lngcm899rmq6nh1mspi1qqkmqq01-python3.14-djangorestframework-3.18.3/lib/python3.14/site-packages/rest_framework/schemas/__init__.py&quot;, line 32, in &lt;module&gt;
    authentication_classes=api_settings.DEFAULT_AUTHENTICATION_CLASSES,
                           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/2nx2lngcm899rmq6nh1mspi1qqkmqq01-python3.14-djangorestframework-3.18.3/lib/python3.14/site-packages/rest_framework/settings.py&quot;, line 231, in __getattr__
    val = perform_import(val, attr)
  File &quot;/nix/store/2nx2lngcm899rmq6nh1mspi1qqkmqq01-python3.14-djangorestframework-3.18.3/lib/python3.14/site-packages/rest_framework/settings.py&quot;, line 174, in perform_import
    return [import_from_string(item, setting_name) for item in val]
            ~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/2nx2lngcm899rmq6nh1mspi1qqkmqq01-python3.14-djangorestframework-3.18.3/lib/python3.14/site-packages/rest_framework/settings.py&quot;, line 186, in import_from_string
    raise ImportError(msg)
ImportError: Could not import &#x27;users.authentication.ApiTokenAuthentication&#x27; for API setting &#x27;DEFAULT_AUTHENTICATION_CLASSES&#x27;. ImportError: cannot import name &#x27;APIView&#x27; from partially initialized module &#x27;rest_framework.views&#x27; (most likely due to a circular import) (/nix/store/2nx2lngcm899rmq6nh1mspi1qqkmqq01-python3.14-djangorestframework-3.18.3/lib/python3.14/site-packages/rest_framework/views.py).</pre>

pacu
<pre>Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built pacu-1.7.0-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/pacu-1.7.0...OK
Repacking wheel as ./pacu-1.7.0-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for pacu-1.7.0-py3-none-any.whl
  - sqlalchemy&lt;2.1,&gt;=1.3 not satisfied by version 2.1.10
  - sqlalchemy-utils&lt;0.42.0,&gt;=0.37.2 not satisfied by version 0.43.0</pre>

lasuite-docs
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
No package metadata was found for lasuite-docs
This usually means that the derivation&#x27;s pname does not correspond to the project name, as found on PyPI, in pyproject.toml, or in setup.{py,cfg}.
Use the normalized name for the derivation&#x27;s pname and its attribute name in python3Packages.
See https://packaging.python.org/en/latest/specifications/name-normalization/.</pre>

python314Packages.drf-standardized-errors
<pre>source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file &quot;source/tox.ini&quot;
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...

ERROR Unmet dependencies (checked against /nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11/bin/python3.14):
	flit_core&lt;4,&gt;=3.2
		wanted: &lt;4,&gt;=3.2
		found: 4.2.0</pre>

sendspin
<pre>/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11/lib/python3.14/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
tests/tui/test_volume_state.py:11: in &lt;module&gt;
    from sendspin.tui.app import AppArgs, AppState, SendspinApp
sendspin/tui/app.py:23: in &lt;module&gt;
    from aiosendspin.models.core import (
E   ImportError: cannot import name &#x27;GroupUpdateServerPayload&#x27; from &#x27;aiosendspin.models.core&#x27; (/nix/store/4fmdgkb15g2mifrpsfqpb9ckiwdfcycz-python3.14-aiosendspin-14.0.0/lib/python3.14/site-packages/aiosendspin/models/core.py)
=========================== short test summary info ============================
ERROR tests/serve/test_coordinator.py
ERROR tests/serve/test_integration.py
ERROR tests/serve/test_ipc.py
ERROR tests/serve/test_server.py
ERROR tests/serve/test_worker.py
ERROR tests/tui/test_create_client.py
ERROR tests/tui/test_metadata_clear.py
ERROR tests/tui/test_visualizer.py
ERROR tests/tui/test_volume_state.py
!!!!!!!!!!!!!!!!!!! Interrupted: 9 errors during collection !!!!!!!!!!!!!!!!!!!!
============================== 9 errors in 10.23s ==============================</pre>

scantpaper
<pre>scantpaper/tests/test_imageview.py::test_imageview_draw
  /build/source/scantpaper/imageview.py:478: DeprecationWarning: Gtk.StyleContext.get_background_color is deprecated
    bgcol = style.get_background_color(Gtk.StateFlags.NORMAL)

scantpaper/tests/test_simplelist.py::test_error
  /build/source/scantpaper/simplelist.py:58: UserWarning: column type &#x27;new&#x27; has no &#x27;type&#x27; field; did you create a custom column type incorrectly?
  limping along with &#x27;&lt;class &#x27;str&#x27;&gt;&#x27;
    warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
================================ tests coverage ================================
_______________ coverage: platform linux, python 3.14.11-final-0 _______________

Coverage HTML written to dir htmlcov
Required test coverage of 98% reached. Total coverage: 98.94%
=========================== short test summary info ============================
FAILED scantpaper/tests/test_1162_save_multipage_pdf.py::test_save_multipage_pdf - AssertionError: no other fonts embedded in multipage PDF
FAILED scantpaper/tests/test_211_tools.py::test_analyse_blank - IndexError: list index out of range
FAILED scantpaper/tests/test_211_tools.py::test_analyse_dark - IndexError: list index out of range
= 3 failed, 976 passed, 1 skipped, 4 xfailed, 1 xpassed, 845 warnings in 319.13s (0:05:19) =</pre>

sideband
<pre>sideband 2.3.2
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
Check whether the following modules can be imported: sbapp
Running phase: pythonMetadataCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonMetadataCheckPhase&quot; }
Executing pythonMetadataCheckPhase
No package metadata was found for sideband
This usually means that the derivation&#x27;s pname does not correspond to the project name, as found on PyPI, in pyproject.toml, or in setup.{py,cfg}.
Use the normalized name for the derivation&#x27;s pname and its attribute name in python3Packages.
See https://packaging.python.org/en/latest/specifications/name-normalization/.</pre>

vastai
<pre>Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Setting POETRY_DYNAMIC_VERSIONING_BYPASS to 1.8.3
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built vastai-1.8.3-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/vastai-1.8.3...OK
Repacking wheel as ./vastai-1.8.3-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for vastai-1.8.3-py3-none-any.whl
  - pycryptodome&lt;4.0,&gt;=3.20 not satisfied by version 4.6.0</pre>

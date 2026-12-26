From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.qrcode: 8.2 -> 8.3.1
Date: Sat, 26 Dec 2026 18:18:54 +0000
Message-ID: <607676.c8100024378@nixpkgs.nixlore.dev>
In-Reply-To: <607676@nixpkgs.nixlore.dev>
References: <607676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607676#issuecomment-8100024378
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261226181854.RWEuoGacgPSnIwSOoLOPTxnxcEGEsuHH07Gz-hPt8Ao@z>

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 607676`
Commit: `e11954fa9fea0a7e061d3f06884d725f38ab8da9`

---
### `x86_64-linux`

  ⏩ 4 packages marked as broken and skipped:

- electron-cash
- electrum-grs
- electrum-ltc
- mautrix-telegram

  ⏩ 3 packages blacklisted:

- tests.writers.data.json
- tests.writers.data.yaml
- tests.writers.data.toml

  ❌ 48 packages failed to build:

- canaille
- btcli (python314Packages.bittensor)
- electrum
- blockstream-electrs
- devtoolbox
- authentik
- kirocrew
- glitchtip
- inventree
- lasuite-docs
- lasuite-drive
- keeper-commander
- froide
- maigret
- froide-govplan
- pacu
- ocrmypdf (python314Packages.ocrmypdf)
- home-assistant-custom-components.opendisplay
- powerdns-admin
- pgadmin4
- pgadmin4-desktopmode
- peering-manager
- paperless-ngx
- python314Packages.drf-standardized-errors
- open-webui
- python314Packages.flask-security
- litellm
- cai
- calibre-web
- open-terminal
- python314Packages.python-escpos
- python314Packages.llama-index-readers-file
- sendspin (python314Packages.sendspin)
- python314Packages.llama-index-readers-s3
- python315Packages.python-escpos
- scantpaper
- docling-serve (python314Packages.docling-serve)
- sideband
- sylkserver
- rayforge
- typ2docx
- vastai
- newelle
- umap
- tocpdf
- weblate
- python314Packages.unstructured
- unstructured-api

  ✅ 198 packages built:

- arubaotp-seed-extractor
- blocksat-cli (python314Packages.blocksat-cli)
- buildbot-worker (buildbotPackages.buildbot-worker)
- bili-live-tool
- buildbot (buildbotPackages.buildbot)
- buildbot-ui (buildbotPackages.buildbot-ui)
- buildbot-full (buildbotPackages.buildbot-full)
- cobang
- cewler
- better-control
- freeipa
- bambuddy
- comic-mandown
- gigalixir
- fdroidserver
- git-credential-aol
- basalt-llm
- git-credential-gmail
- git-credential-outlook
- git-credential-yahoo
- git-msgraph
- datalad (python314Packages.datalad)
- git-credential-email
- gnome-keysign
- git-protonmail
- gajim
- datalad-gooey (python314Packages.datalad-gooey)
- dispatcharr
- git-annex (haskellPackages.git-annex)
- git-annex-metadata-gui
- lyto
- magic-wormhole (python314Packages.magic-wormhole)
- lxmf
- faugus-launcher
- mailman-web (mailmanPackages.web)
- lasuite-meet
- md2pdf
- mailmanPackages.postorius
- mailmanPackages.hyperkitty
- netbox (netbox_4_7)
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
- netboxPlugins.netbox-attachments
- netboxPlugins.netbox-cable-labels
- nomadnet (python314Packages.nomadnet)
- mealie
- onionshare
- netboxPlugins.netbox-bgp
- onionshare-gui
- paperless-asn-qr-codes
- netboxPlugins.netbox-config-backup
- netboxPlugins.netbox-contract
- home-assistant-custom-components.waste_collection_schedule
- pdfposter
- netboxPlugins.netbox-custom-objects
- komikku
- posteid-seed-extractor
- pdfding
- pyhanko-cli
- python314Packages.autobahn
- python314Packages.borb_2
- python314Packages.camelot
- python314Packages.borb
- python314Packages.channels
- python314Packages.comicon
- python314Packages.channels-redis
- python314Packages.daphne
- python314Packages.datalad-next
- python314Packages.dj-rest-auth
- python314Packages.django-allauth
- python314Packages.datalad-core
- python314Packages.django-mailman3
- python314Packages.django-mfa3
- python314Packages.django-otp
- python314Packages.django-otp-webauthn
- python314Packages.django-structlog
- python314Packages.django-two-factor-auth
- portprotonqt
- python314Packages.django-filingcabinet
- mdbook-pdf-outline
- python314Packages.drafthorse
- python314Packages.drf-spectacular
- python314Packages.fpdf2
- pretalx
- python314Packages.git-annex-adapter
- python314Packages.heudiconv
- pretix
- python314Packages.html2pdf4doc
- python314Packages.extract-msg
- python314Packages.lxmf
- python314Packages.lxst
- python314Packages.magic-wormhole-mailbox-server
- python314Packages.magic-wormhole-transit-relay
- python314Packages.mail-parser
- python314Packages.mandown
- python314Packages.md2pdf
- python314Packages.odl-renderer
- python314Packages.opensfm
- python314Packages.mailsuite
- python314Packages.pyhanko
- python314Packages.pypdf
- python314Packages.qrcode
- python314Packages.qrcode-terminal
- parsedmarc (python314Packages.parsedmarc)
- python314Packages.reportlab-qrcode
- python314Packages.pymisp
- python314Packages.strawberry-graphql-django
- python314Packages.qcodes-contrib-drivers
- python314Packages.unstructured-client
- python314Packages.xhtml2pdf
- python314Packages.strawberry-graphql
- python314Packages.docling-slim
- python315Packages.borb
- docling (python314Packages.docling)
- python315Packages.blocksat-cli
- python315Packages.borb_2
- python314Packages.docling-jobkit
- diffoscopeMinimal
- python314Packages.docling-mcp
- python315Packages.qrcode-terminal
- python315Packages.reportlab-qrcode
- python315Packages.qrcode
- qr-backup
- python314Packages.llama-index-readers-docling
- xml2rfc (python314Packages.xml2rfc)
- python314Packages.ratarmountcore
- reticulated
- ratarmount (python314Packages.ratarmount)
- python315Packages.git-annex-adapter
- python315Packages.pypdf
- rns
- social-engineer-toolkit
- sasview
- python315Packages.drafthorse
- python315Packages.comicon
- render50
- python315Packages.mandown
- python315Packages.xml2rfc
- tests.replaceVars.replaceVars.succeeds-with-exemption
- tests.replaceVars.replaceVarsWith.succeeds
- tests.replaceVars.replaceVarsWith.succeeds-with-exemption
- python315Packages.extract-msg
- python315Packages.mail-parser
- tests.substitute.legacySingleArg
- tests.substitute.legacyVar
- tests.testers.testEqualContents.emptyFileAndDir
- tests.testers.testEqualContents.equalDir
- tests.testers.testEqualContents.equalExe
- tests.testers.testEqualContents.fileDiff
- tests.testers.testEqualContents.fileMissing
- tests.testers.testEqualContents.nonExistentPath
- tests.replaceVars.replaceVars.succeeds
- tests.testers.testEqualContents.unequalExeInDir
- tests.trivial-builders.symlinkJoin.symlinkJoin
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths-skip-missing
- tests.testers.testEqualContents.unequalExe
- tests.trivial-builders.symlinkJoin.symlinkJoin-structured-attrs
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths-skip-not-directories
- tests.substitute.substitutions
- tests.substitute.legacySingleReplace
- tests.substitute.legacyString
- warpinator
- xnlinkfinder
- xsser
- strictdoc
- tandoor-recipes
- tests.dotnet.use-dotnet-from-env.fallback
- tests.dotnet.structured-attrs.check-output
- tests.dotnet.use-dotnet-from-env.use-dotnet-root-env
- tests.dotnet.final-attrs.override-modifies-output
- tests.dotnet.final-attrs.override-has-no-effect
- tests.dotnet.final-attrs.output-matches-const
- tests.dotnet.use-dotnet-from-env.use-dotnet-path-env
- tests.dotnet.final-attrs.check-output
- diffoscope
- python314Packages.otter-grader

---

Error logs: `x86_64-linux`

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

ocrmypdf
<pre>Recompressing JPEGs  ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━   0% 0/0 -:--:--
Deflating JPEGs      ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━   0% 0/0 -:--:--
JBIG2                ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━   0% 0/0 -:--:--
------------------------------ Captured log call -------------------------------
WARNING  ocrmypdf._exec.tesseract:tesseract.py:344 [tesseract] took too long to OCR - skipping
=============================== warnings summary ===============================
tests/test_form_appearance.py::test_malformed_form[AcroForm-wrong0]
tests/test_form_appearance.py::test_malformed_form[AcroForm-wrong1]
tests/test_form_appearance.py::test_malformed_form[AcroForm-42]
tests/test_form_appearance.py::test_malformed_form[AcroForm-wrong3]
  /build/source/tests/test_form_appearance.py:369: PageCopyWarning: This document has 1 form widget annotation(s) that are not reachable from /AcroForm; they may not display in Adobe Acrobat. Use Pdf.add_pages_from() to copy pages with forms.
    pdf.save(path)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_pdfa_internal.py::test_validation_performance - AssertionError: validation took 24.3 s
assert 24.253116285981378 &lt; 20.0
FAILED tests/test_graft.py::test_text_layer_bbox_with_offset_mediabox[400-fpdf2] - AssertionError: Expected a grafted text layer
assert []
= 2 failed, 2697 passed, 341 skipped, 3 xfailed, 4 warnings in 353.70s (0:05:53) =</pre>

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
==== 17 failed, 226 passed, 2 deselected, 248 warnings in 144.24s (0:02:24) ====</pre>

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

python314Packages.python-escpos
<pre>
test/test_functions/test_function_qr_non-native.py:40: AssertionError
----------------------------- Captured stdout call -----------------------------
The media.width.pixel field of the printer profile is not set. The center flag will have no effect.
b&#x27;\x1bt\x00\n\x1dv0\x00\x03\x00\x17\x00\x00\x00\x00\x7f-\xfcA9\x04]mt])t]\x15tA\x05\x04\x7fU\xfc\x00l\x00w\xfb\x10\nQ\x18i\xe4D\x1a\xa1\x18\x17\x85\\\x00Z\xa8\x7fK\xbcAN\xe8]K\xb4]!\x18]DDAa\x10\x7fUT\x00\x00\x00\n\n&#x27;
=========================== short test summary info ============================
FAILED test/test_functions/test_function_qr_non-native.py::test_image - AssertionError: assert b&#x27;\x1bt\x00\n...0\x00\x00\n\n&#x27; == b&#x27;\x1bt\x00\n...0\x00\x00\n\n&#x27;

  At index 16 diff: b&#x27;-&#x27; != b&#x27;\x1d&#x27;

  Full diff: (-: missing in left side, +: extra in left side)
  - (b&#x27;\x1bt\x00\n\x1dv0\x00\x03\x00\x17\x00\x00\x00\x00\x7f\x1d\xfcAu\x04]\x1dt&#x27;
  ?                                                         ^^^^     ^     ^^^^
  + (b&#x27;\x1bt\x00\n\x1dv0\x00\x03\x00\x17\x00\x00\x00\x00\x7f-\xfcA9\x04]mt])t]&#x27;
  ?                                                         ^     ^     ^ ++++
  -  b&#x27;]et]%tAI\x04\x7fU\xfc\x00 \x00}\xca\xa8h\xdf u\x95\x80x/ \x0b\xf4\x98\x00T&#x27;
  -  b&#x27;\x90\x7fzxA\x00\xd0]zp]o ]u\x80Ao(\x7fd\x90\x00\x00\x00\n\n&#x27;)
  +  b&#x27;\x15tA\x05\x04\x7fU\xfc\x00l\x00w\xfb\x10\nQ\x18i\xe4D\x1a\xa1\x18\x17&#x27;
  +  b&#x27;\x85\\\x00Z\xa8\x7fK\xbcAN\xe8]K\xb4]!\x18]DDAa\x10\x7fUT\x00\x00\x00\n\n&#x27;)
================== 1 failed, 290 passed, 9 skipped in 15.50s ===================</pre>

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
============================== 9 errors in 5.43s ===============================</pre>

python315Packages.python-escpos
<pre>
test/test_functions/test_function_qr_non-native.py:40: AssertionError
----------------------------- Captured stdout call -----------------------------
The media.width.pixel field of the printer profile is not set. The center flag will have no effect.
b&#x27;\x1bt\x00\n\x1dv0\x00\x03\x00\x17\x00\x00\x00\x00\x7f-\xfcA9\x04]mt])t]\x15tA\x05\x04\x7fU\xfc\x00l\x00w\xfb\x10\nQ\x18i\xe4D\x1a\xa1\x18\x17\x85\\\x00Z\xa8\x7fK\xbcAN\xe8]K\xb4]!\x18]DDAa\x10\x7fUT\x00\x00\x00\n\n&#x27;
=========================== short test summary info ============================
FAILED test/test_functions/test_function_qr_non-native.py::test_image - AssertionError: assert b&#x27;\x1bt\x00\n...0\x00\x00\n\n&#x27; == b&#x27;\x1bt\x00\n...0\x00\x00\n\n&#x27;

  At index 16 diff: b&#x27;-&#x27; != b&#x27;\x1d&#x27;

  Full diff: (-: missing in left side, +: extra in left side)
  - (b&#x27;\x1bt\x00\n\x1dv0\x00\x03\x00\x17\x00\x00\x00\x00\x7f\x1d\xfcAu\x04]\x1dt&#x27;
  ?                                                         ^^^^     ^     ^^^^
  + (b&#x27;\x1bt\x00\n\x1dv0\x00\x03\x00\x17\x00\x00\x00\x00\x7f-\xfcA9\x04]mt])t]&#x27;
  ?                                                         ^     ^     ^ ++++
  -  b&#x27;]et]%tAI\x04\x7fU\xfc\x00 \x00}\xca\xa8h\xdf u\x95\x80x/ \x0b\xf4\x98\x00T&#x27;
  -  b&#x27;\x90\x7fzxA\x00\xd0]zp]o ]u\x80Ao(\x7fd\x90\x00\x00\x00\n\n&#x27;)
  +  b&#x27;\x15tA\x05\x04\x7fU\xfc\x00l\x00w\xfb\x10\nQ\x18i\xe4D\x1a\xa1\x18\x17&#x27;
  +  b&#x27;\x85\\\x00Z\xa8\x7fK\xbcAN\xe8]K\xb4]!\x18]DDAa\x10\x7fUT\x00\x00\x00\n\n&#x27;)
================== 1 failed, 290 passed, 9 skipped in 15.81s ===================</pre>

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

umap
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
No package metadata was found for umap
This usually means that the derivation&#x27;s pname does not correspond to the project name, as found on PyPI, in pyproject.toml, or in setup.{py,cfg}.
Use the normalized name for the derivation&#x27;s pname and its attribute name in python3Packages.
See https://packaging.python.org/en/latest/specifications/name-normalization/.</pre>

From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rapidfuzz-cpp: 4.1.0 -> 4.2.0
Date: Mon, 28 Dec 2026 05:48:32 +0000
Message-ID: <608214.c8140690657@nixpkgs.nixlore.dev>
In-Reply-To: <608214@nixpkgs.nixlore.dev>
References: <608214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608214#issuecomment-8140690657
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 608214`
Commit: `9d59c1c8092227c8ea56c98640987c31c8fcf676`

---
### `x86_64-linux`

  ❌ 24 packages failed to build:

- creds
- carburetor
- angr-management
- home-assistant-custom-components.closest_intent
- knowsmore
- osc-cli
- graphify
- owocr
- librelane
- puddletag
- python314Packages.cltk
- inventree
- python314Packages.deepface
- python314Packages.epitran
- python314Packages.codecarbon
- python314Packages.panphon
- python314Packages.pytorch-bench
- reproto
- rimsort
- tractor
- tts
- unstructured-api
- python314Packages.unstructured
- weblate

  ✅ 79 packages built:

- atomic-operator
- calibre-web
- azure-cli-extensions.rdbms-connect
- gnome-pass-search-provider
- gruut (python314Packages.gruut)
- changedetection-io
- ibus-engines.uniemoji
- eyewitness
- inventree-part-import
- instawow
- dispatcharr
- minimax-mcp
- minuspod
- mealie
- mov-cli
- mokuro
- mycli
- mvt
- nocturne
- ossia-score
- pdfding
- poetry
- poetryPlugins.poetry-plugin-export
- poetryPlugins.poetry-plugin-shell
- poetryPlugins.poetry-plugin-up
- poetryPlugins.poeblix
- pynitrokey
- pyradio
- python314Packages.attacut
- python314Packages.autofaiss
- python314Packages.avwx-engine
- python314Packages.cleo
- poetryPlugins.poetry-plugin-migrate
- python314Packages.comicapi
- python314Packages.edgartools
- python314Packages.fire
- python314Packages.fuzzywuzzy
- python314Packages.jarowinkler
- python314Packages.jiwer
- python314Packages.levenshtein
- python314Packages.executorch
- python314Packages.nkdfu
- python314Packages.llama-stack-client
- python314Packages.manga-ocr
- python314Packages.pdf2docx
- python314Packages.pynitrokey
- python314Packages.rapidfuzz
- python314Packages.ssg
- python314Packages.stix2
- python314Packages.pydeprecate
- python314Packages.syncedlyrics
- python314Packages.thefuzz
- python314Packages.supervision
- python314Packages.trackers
- python314Packages.torchao
- python314Packages.rigour
- portprotonqt
- paperless-ngx
- trytond (python314Packages.trytond)
- python314Packages.translation-finder
- python314Packages.unsloth-zoo
- python314Packages.videocr
- python314Packages.weblate-language-data
- python314Packages.translate-toolkit
- rapidfuzz-cpp
- python314Packages.unsloth
- python314Packages.wiktextract
- spotdl
- streamrip
- python314Packages.unstructured-inference
- tauon
- streamcontroller
- typ2docx
- ulauncher
- whichllm
- wordbook
- xsstrike
- frigate
- tandoor-recipes

---

Error logs: `x86_64-linux`

creds
<pre>checking for references to /build/ in /nix/store/cvsl969ng1gnyj3hphkwc858gcylv6a2-creds-0.5.3-dist...
patching script interpreter paths in /nix/store/cvsl969ng1gnyj3hphkwc858gcylv6a2-creds-0.5.3-dist
shrinking RPATHs of ELF executables and libraries in /nix/store/hhkj0z5bgs0njmf1ikj0x09341kiwjwl-creds-0.5.3
checking for references to /build/ in /nix/store/hhkj0z5bgs0njmf1ikj0x09341kiwjwl-creds-0.5.3...
patching script interpreter paths in /nix/store/hhkj0z5bgs0njmf1ikj0x09341kiwjwl-creds-0.5.3
stripping (with command strip and flags -S -p) in /nix/store/hhkj0z5bgs0njmf1ikj0x09341kiwjwl-creds-0.5.3/lib /nix/store/hhkj0z5bgs0njmf1ikj0x09341kiwjwl-creds-0.5.3/bin
Rewriting #!/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11/bin/python3.14 to #!/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11
wrapping `/nix/store/hhkj0z5bgs0njmf1ikj0x09341kiwjwl-creds-0.5.3/bin/creds&#x27;...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Running phase: pythonMetadataCheckPhase
Executing pythonMetadataCheckPhase
No package metadata was found for creds
This usually means that the derivation&#x27;s pname does not correspond to the project name, as found on PyPI, in pyproject.toml, or in setup.{py,cfg}.
Use the normalized name for the derivation&#x27;s pname and its attribute name in python3Packages.
See https://packaging.python.org/en/latest/specifications/name-normalization/.</pre>

home-assistant-custom-components.closest_intent
<pre>INTERNALERROR&gt;   File &quot;/nix/store/pj1jrpvasywq3wgdjs296hxrrg62iw14-python3.14-pytest-9.2.0/lib/python3.14/site-packages/_pytest/main.py&quot;, line 329, in wrap_session
INTERNALERROR&gt;     config._do_configure()
INTERNALERROR&gt;     ~~~~~~~~~~~~~~~~~~~~^^
INTERNALERROR&gt;   File &quot;/nix/store/pj1jrpvasywq3wgdjs296hxrrg62iw14-python3.14-pytest-9.2.0/lib/python3.14/site-packages/_pytest/config/__init__.py&quot;, line 1370, in _do_configure
INTERNALERROR&gt;     self.hook.pytest_configure.call_historic(kwargs=dict(config=self))
INTERNALERROR&gt;     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^
INTERNALERROR&gt;   File &quot;/nix/store/nphqahjndjjkf246j94lxqbh32aydz5l-python3.14-pluggy-1.7.0/lib/python3.14/site-packages/pluggy/_caller.py&quot;, line 222, in call_historic
INTERNALERROR&gt;     res = self._hookexec(self.name, self._hookimpls.copy(), kwargs, False)
INTERNALERROR&gt;   File &quot;/nix/store/nphqahjndjjkf246j94lxqbh32aydz5l-python3.14-pluggy-1.7.0/lib/python3.14/site-packages/pluggy/_manager.py&quot;, line 183, in _hookexec
INTERNALERROR&gt;     return self._inner_hookexec(hook_name, methods, kwargs, firstresult)
INTERNALERROR&gt;            ~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
INTERNALERROR&gt;   File &quot;/nix/store/nphqahjndjjkf246j94lxqbh32aydz5l-python3.14-pluggy-1.7.0/lib/python3.14/site-packages/pluggy/_execution.py&quot;, line 195, in _multicall
INTERNALERROR&gt;     raise exception
INTERNALERROR&gt;   File &quot;/nix/store/nphqahjndjjkf246j94lxqbh32aydz5l-python3.14-pluggy-1.7.0/lib/python3.14/site-packages/pluggy/_execution.py&quot;, line 147, in _multicall
INTERNALERROR&gt;     res = hook_impl.function(*args)
INTERNALERROR&gt;   File &quot;/nix/store/x9fiih63kvvqszhml7am9xf29calsgav-python3.14-pytest-asyncio-1.5.0/lib/python3.14/site-packages/pytest_asyncio/plugin.py&quot;, line 306, in pytest_configure
INTERNALERROR&gt;     warnings.warn(PytestDeprecationWarning(_DEFAULT_FIXTURE_LOOP_SCOPE_UNSET))
INTERNALERROR&gt;     ~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
INTERNALERROR&gt; pytest.PytestDeprecationWarning: The configuration option &quot;asyncio_default_fixture_loop_scope&quot; is unset.
INTERNALERROR&gt; The event loop scope for asynchronous fixtures will default to the fixture scope. Future versions of pytest-asyncio will default the loop scope for asynchronous fixtures to &quot;function&quot; scope. Set the default fixture loop scope explicitly in order to avoid unexpected behavior in the future. Valid fixture loop scopes are: &quot;function&quot;, &quot;class&quot;, &quot;module&quot;, &quot;package&quot;, &quot;session&quot;. Set it to &quot;fixture-scope&quot; to keep the current behavior.</pre>

knowsmore
<pre>patching script interpreter paths in /nix/store/1lr6r49rhdzscjf1jm6alq28bnwb3lvk-knowsmore-0.1.52
stripping (with command strip and flags -S -p) in /nix/store/1lr6r49rhdzscjf1jm6alq28bnwb3lvk-knowsmore-0.1.52/lib /nix/store/1lr6r49rhdzscjf1jm6alq28bnwb3lvk-knowsmore-0.1.52/bin
Rewriting #!/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11/bin/python3.14 to #!/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11
wrapping `/nix/store/1lr6r49rhdzscjf1jm6alq28bnwb3lvk-knowsmore-0.1.52/bin/knowsmore&#x27;...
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
Check whether the following modules can be imported: knowsmore
Running phase: pythonMetadataCheckPhase
Executing pythonMetadataCheckPhase
The &#x27;knowsmore&#x27; derivation has version &#x27;0.1.52&#x27; but .dist-info/METADATA specifies version &#x27;0.0.0&#x27;.
This usually means that the wrong version is hardcoded in pyproject.toml or setup.{py,cfg}.
Use the pyprojectVersionPatchHook or patch the version manually so that the project metadata matches the derivation&#x27;s version.</pre>

osc-cli
<pre>checking for references to /build/ in /nix/store/32zf4zh20dfjd0sz215jvilxdviw81l6-osc-cli-1.11.0-dist...
patching script interpreter paths in /nix/store/32zf4zh20dfjd0sz215jvilxdviw81l6-osc-cli-1.11.0-dist
shrinking RPATHs of ELF executables and libraries in /nix/store/dk93zdg3xc29z149w85fpa5c829szc7f-osc-cli-1.11.0
checking for references to /build/ in /nix/store/dk93zdg3xc29z149w85fpa5c829szc7f-osc-cli-1.11.0...
patching script interpreter paths in /nix/store/dk93zdg3xc29z149w85fpa5c829szc7f-osc-cli-1.11.0
stripping (with command strip and flags -S -p) in /nix/store/dk93zdg3xc29z149w85fpa5c829szc7f-osc-cli-1.11.0/lib /nix/store/dk93zdg3xc29z149w85fpa5c829szc7f-osc-cli-1.11.0/bin
Rewriting #!/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11/bin/python3.14 to #!/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11
wrapping `/nix/store/dk93zdg3xc29z149w85fpa5c829szc7f-osc-cli-1.11.0/bin/osc-cli&#x27;...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Running phase: pythonMetadataCheckPhase
Executing pythonMetadataCheckPhase
No package metadata was found for osc-cli
This usually means that the derivation&#x27;s pname does not correspond to the project name, as found on PyPI, in pyproject.toml, or in setup.{py,cfg}.
Use the normalized name for the derivation&#x27;s pname and its attribute name in python3Packages.
See https://packaging.python.org/en/latest/specifications/name-normalization/.</pre>

puddletag
<pre>removing build/bdist.linux-x86_64/wheel
/build/source/dist /build/source
Unpacking to: unpacked/puddletag-2.5.0...OK
Traceback (most recent call last):
  File &quot;&lt;frozen runpy&gt;&quot;, line 203, in _run_module_as_main
  File &quot;&lt;frozen runpy&gt;&quot;, line 88, in _run_code
  File &quot;/nix/store/cf5d0c5bi0w983rib8a89lqvjp2kik16-python3.14-wheel-0.48.0/lib/python3.14/site-packages/wheel/__main__.py&quot;, line 25, in &lt;module&gt;
    main()
    ~~~~^^
  File &quot;/nix/store/cf5d0c5bi0w983rib8a89lqvjp2kik16-python3.14-wheel-0.48.0/lib/python3.14/site-packages/wheel/__main__.py&quot;, line 21, in main
    sys.exit(cli_main())
             ~~~~~~~~^^
  File &quot;/nix/store/cf5d0c5bi0w983rib8a89lqvjp2kik16-python3.14-wheel-0.48.0/lib/python3.14/site-packages/wheel/_commands/__init__.py&quot;, line 167, in main
    args.func(args)
    ~~~~~~~~~^^^^^^
  File &quot;/nix/store/cf5d0c5bi0w983rib8a89lqvjp2kik16-python3.14-wheel-0.48.0/lib/python3.14/site-packages/wheel/_commands/__init__.py&quot;, line 22, in pack_f
    from .pack import pack
  File &quot;/nix/store/cf5d0c5bi0w983rib8a89lqvjp2kik16-python3.14-wheel-0.48.0/lib/python3.14/site-packages/wheel/_commands/pack.py&quot;, line 9, in &lt;module&gt;
    from packaging.version import InvalidVersion, Version
ModuleNotFoundError: No module named &#x27;packaging&#x27;</pre>

inventree
<pre>    import common.serializers
  File &quot;/nix/store/2plbcz6v0d9h4sprckgbf54fhzjfvqib-inventree-1.7.6/lib/inventree/src/backend/InvenTree/common/serializers.py&quot;, line 27, in &lt;module&gt;
    from InvenTree.mixins import DataImportExportSerializerMixin
  File &quot;/nix/store/2plbcz6v0d9h4sprckgbf54fhzjfvqib-inventree-1.7.6/lib/inventree/src/backend/InvenTree/InvenTree/mixins.py&quot;, line 3, in &lt;module&gt;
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

python314Packages.codecarbon
<pre>
-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR carbonserver/tests/api/container_test.py
ERROR carbonserver/tests/api/service/test_auth_context.py
ERROR carbonserver/tests/api/service/test_emission_service.py
ERROR carbonserver/tests/api/service/test_experiments_service.py
ERROR carbonserver/tests/api/service/test_organization_service.py
ERROR carbonserver/tests/api/service/test_project_service.py
ERROR carbonserver/tests/api/service/test_project_tokens_service.py
ERROR carbonserver/tests/api/service/test_run_service.py
ERROR carbonserver/tests/api/service/test_sign_up_service.py
ERROR carbonserver/tests/api/service/test_telemetry_service.py
ERROR carbonserver/tests/api/service/test_user_service.py
ERROR carbonserver/tests/api/usecase/experiment/test_project_global_sum_by_experiment_usecase.py
ERROR carbonserver/tests/api/usecase/organization/test_organization_detailed_sums.py
ERROR carbonserver/tests/api/usecase/project/test_project_detailed_sums.py
ERROR carbonserver/tests/api/usecase/run/test_experiment_sum_by_run_usecase.py
!!!!!!!!!!!!!!!!!!! Interrupted: 15 errors during collection !!!!!!!!!!!!!!!!!!!
======================== 3 warnings, 15 errors in 3.01s ========================</pre>

python314Packages.panphon
<pre>----------------------------------------------------------------------
Traceback (most recent call last):
  File &quot;/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11/lib/python3.14/test/test_support.py&quot;, line 901, in test_subprocess_traceback_is_cause
    self.assertEqual(len(result.failures), 1)
    ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^
AssertionError: 0 != 1

======================================================================
FAIL: test_subtests_reported_individually (test.test_support.TestIsolated.test_subtests_reported_individually)
----------------------------------------------------------------------
Traceback (most recent call last):
  File &quot;/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11/lib/python3.14/test/test_support.py&quot;, line 889, in test_subtests_reported_individually
    self.assertEqual(len(result.failures), 1)
    ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^
AssertionError: 0 != 1

----------------------------------------------------------------------
Ran 72 tests in 13.309s

FAILED (failures=14, errors=4, skipped=2)</pre>

reproto
<pre>Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
Executing versionCheckPhase
Successfully managed to find version 0.4.0 in the output of the command /nix/store/0k1x0rvaw00hcxrpnbnwcc12chsiq5cb-reproto-0.4.0/bin/reproto --version
reproto, version 0.4.0
Python protobuf 7.37.0 ({{storeDir}}/lib/python3.14/site-packages/google/protobuf)
Finished versionCheckPhase
no Makefile or custom installCheckPhase, doing nothing
reproto-instantiate-schema, version 0.4.0
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: reproto
Running phase: pythonMetadataCheckPhase
Executing pythonMetadataCheckPhase
No package metadata was found for reproto
This usually means that the derivation&#x27;s pname does not correspond to the project name, as found on PyPI, in pyproject.toml, or in setup.{py,cfg}.
Use the normalized name for the derivation&#x27;s pname and its attribute name in python3Packages.
See https://packaging.python.org/en/latest/specifications/name-normalization/.</pre>

tractor
<pre>shrinking RPATHs of ELF executables and libraries in /nix/store/06s8vz8apgxr31wmvmyckr677af3x37f-tractor-5.2.0
checking for references to /build/ in /nix/store/06s8vz8apgxr31wmvmyckr677af3x37f-tractor-5.2.0...
patching script interpreter paths in /nix/store/06s8vz8apgxr31wmvmyckr677af3x37f-tractor-5.2.0
stripping (with command strip and flags -S -p) in /nix/store/06s8vz8apgxr31wmvmyckr677af3x37f-tractor-5.2.0/lib /nix/store/06s8vz8apgxr31wmvmyckr677af3x37f-tractor-5.2.0/bin
Rewriting #!/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11/bin/python3.14 to #!/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11
wrapping `/nix/store/06s8vz8apgxr31wmvmyckr677af3x37f-tractor-5.2.0/bin/tractor&#x27;...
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
No package metadata was found for tractor
This usually means that the derivation&#x27;s pname does not correspond to the project name, as found on PyPI, in pyproject.toml, or in setup.{py,cfg}.
Use the normalized name for the derivation&#x27;s pname and its attribute name in python3Packages.
See https://packaging.python.org/en/latest/specifications/name-normalization/.</pre>

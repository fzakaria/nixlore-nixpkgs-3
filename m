From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python3Packages.rapidfuzz: 3.14.7 -> 4.0.0
Date: Sat, 19 Dec 2026 08:09:47 +0000
Message-ID: <603980.c7863648382@nixpkgs.nixlore.dev>
In-Reply-To: <603980@nixpkgs.nixlore.dev>
References: <603980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603980#issuecomment-7863648382
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219080947.VcUS1BcpWpBaCUbcTW0A_qKIFODF7TwqPkLqsGL3Mus@z>

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 603980`
Commit: `fdcede57245990b4e2fe87db671a00592f179780`

---
### `x86_64-linux`

  ⏩ 1 package marked as broken and skipped:

- python313Packages.paddleocr

  ❌ 34 packages failed to build:

- calibre-web
- azure-cli-extensions.rdbms-connect
- angr-management
- inventree-part-import
- librelane
- minimax-mcp
- eyewitness
- mycli
- mov-cli
- python313Packages.comicapi
- python313Packages.epitran
- python313Packages.gdsfactory
- python313Packages.jarowinkler
- python313Packages.kfactory
- python313Packages.panphon
- python313Packages.rigour
- python313Packages.thefuzz
- python313Packages.torchao
- python313Packages.unsloth
- python313Packages.unsloth-zoo
- python313Packages.executorch
- python314Packages.comicapi
- python314Packages.epitran
- python314Packages.jarowinkler
- python314Packages.panphon
- python314Packages.thefuzz
- python314Packages.rigour
- paperless-ngx
- python313Packages.unstructured
- python314Packages.unstructured
- whichllm
- unstructured-api
- tandoor-recipes
- weblate

  ✅ 117 packages built:

- atomic-operator
- carburetor
- creds
- gnome-pass-search-provider
- changedetection-io
- gruut
- ibus-engines.uniemoji
- graphify
- instawow
- knowsmore
- home-assistant-custom-components.closest_intent
- minuspod
- mokuro
- mvt
- nocturne
- osc-cli
- ossia-score
- frigate
- owocr
- inventree
- poetry
- poetryPlugins.poetry-plugin-export
- poetryPlugins.poetry-plugin-migrate
- poetryPlugins.poetry-plugin-shell
- poetryPlugins.poetry-plugin-up
- mealie
- puddletag
- pynitrokey
- pyradio
- poetryPlugins.poeblix
- pdfding
- apostrophe
- python313Packages.attacut
- python313Packages.avwx-engine
- python313Packages.autofaiss
- python313Packages.cleo
- python313Packages.edgartools
- python313Packages.codecarbon
- python313Packages.fire
- python313Packages.fuzzywuzzy
- portprotonqt
- python313Packages.jiwer
- python313Packages.levenshtein
- python313Packages.llama-stack-client
- python313Packages.deepface
- python313Packages.nkdfu
- python313Packages.manga-ocr
- python313Packages.pdf2docx
- python313Packages.pydeprecate
- python313Packages.pynitrokey
- python313Packages.rapidfuzz
- python313Packages.ssg
- python313Packages.pytorch-bench
- python313Packages.supervision
- python313Packages.syncedlyrics
- python313Packages.stix2
- python313Packages.trackers
- python313Packages.translate-toolkit
- python313Packages.translation-finder
- python313Packages.trytond
- python313Packages.gruut
- python313Packages.videocr
- python313Packages.cltk
- python313Packages.wiktextract
- python314Packages.autofaiss
- python314Packages.avwx-engine
- python314Packages.cleo
- python314Packages.attacut
- python314Packages.cltk
- python314Packages.deepface
- python314Packages.edgartools
- python314Packages.executorch
- python314Packages.fire
- python314Packages.fuzzywuzzy
- python314Packages.codecarbon
- python314Packages.jiwer
- python314Packages.levenshtein
- python314Packages.llama-stack-client
- python314Packages.gruut
- python314Packages.nkdfu
- python314Packages.pdf2docx
- python314Packages.pydeprecate
- python314Packages.pynitrokey
- python314Packages.manga-ocr
- python314Packages.rapidfuzz
- python314Packages.pytorch-bench
- python314Packages.ssg
- python314Packages.stix2
- python314Packages.supervision
- python314Packages.syncedlyrics
- python314Packages.torchao
- python314Packages.trackers
- python314Packages.translate-toolkit
- python314Packages.translation-finder
- python314Packages.trytond
- python314Packages.unsloth-zoo
- python314Packages.unsloth
- python314Packages.videocr
- python314Packages.weblate-language-data
- python313Packages.unstructured-inference
- rapidfuzz-cpp
- reproto
- python314Packages.wiktextract
- spotdl
- streamrip
- python313Packages.weblate-language-data
- tauon
- tractor
- streamcontroller
- trytond
- python314Packages.unstructured-inference
- ulauncher
- typ2docx
- wordbook
- xsstrike
- tts
- rimsort

---

Error logs: `x86_64-linux`

librelane
<pre>Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built librelane-3.0.17-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/librelane-3.0.17...OK
Repacking wheel as ./librelane-3.0.17-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for librelane-3.0.17-py3-none-any.whl
  - rapidfuzz&lt;4,&gt;=3.9.0 not satisfied by version 4.0.0</pre>

mycli
<pre>adding &#x27;mycli/resources/completions/zsh/_mycli&#x27;
adding &#x27;mycli-2.20.0.dist-info/licenses/AUTHORS.rst&#x27;
adding &#x27;mycli-2.20.0.dist-info/licenses/LICENSE.txt&#x27;
adding &#x27;mycli-2.20.0.dist-info/METADATA&#x27;
adding &#x27;mycli-2.20.0.dist-info/WHEEL&#x27;
adding &#x27;mycli-2.20.0.dist-info/entry_points.txt&#x27;
adding &#x27;mycli-2.20.0.dist-info/top_level.txt&#x27;
adding &#x27;mycli-2.20.0.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built mycli-2.20.0-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/mycli-2.20.0...OK
Repacking wheel as ./mycli-2.20.0-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for mycli-2.20.0-py3-none-any.whl
  - rapidfuzz~=3.14.5 not satisfied by version 4.0.0</pre>

python313Packages.comicapi
<pre>adding &#x27;comicapi/data/__init__.py&#x27;
adding &#x27;comicapi/data/publishers.json&#x27;
adding &#x27;comicapi-3.2.0.dist-info/licenses/LICENSE&#x27;
adding &#x27;comicapi-3.2.0.dist-info/METADATA&#x27;
adding &#x27;comicapi-3.2.0.dist-info/WHEEL&#x27;
adding &#x27;comicapi-3.2.0.dist-info/entry_points.txt&#x27;
adding &#x27;comicapi-3.2.0.dist-info/top_level.txt&#x27;
adding &#x27;comicapi-3.2.0.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built comicapi-3.2.0-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/comicapi-3.2.0...OK
Repacking wheel as ./comicapi-3.2.0-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for comicapi-3.2.0-py3-none-any.whl
  - rapidfuzz&lt;4.0.0,&gt;=2.12.0 not satisfied by version 4.0.0</pre>

python313Packages.jarowinkler
<pre>Copying jarowinkler.egg-info to build/bdist.linux-x86_64/wheel/./jarowinkler-2.0.1-py3.13.egg-info
running install_scripts
creating build/bdist.linux-x86_64/wheel/jarowinkler-2.0.1.dist-info/WHEEL
creating &#x27;/build/source/dist/.tmp-5ua6bvwu/jarowinkler-2.0.1-py3-none-any.whl&#x27; and adding &#x27;build/bdist.linux-x86_64/wheel&#x27; to it
adding &#x27;jarowinkler/__init__.py&#x27;
adding &#x27;jarowinkler/__init__.pyi&#x27;
adding &#x27;jarowinkler/py.typed&#x27;
adding &#x27;jarowinkler-2.0.1.dist-info/licenses/LICENSE&#x27;
adding &#x27;jarowinkler-2.0.1.dist-info/METADATA&#x27;
adding &#x27;jarowinkler-2.0.1.dist-info/WHEEL&#x27;
adding &#x27;jarowinkler-2.0.1.dist-info/top_level.txt&#x27;
adding &#x27;jarowinkler-2.0.1.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built jarowinkler-2.0.1-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for jarowinkler-2.0.1-py3-none-any.whl
  - rapidfuzz&lt;4.0.0,&gt;=3.5.2 not satisfied by version 4.0.0</pre>

python313Packages.kfactory
<pre>adding &#x27;kfactory/widgets/__init__.py&#x27;
adding &#x27;kfactory/widgets/interactive.py&#x27;
adding &#x27;kfactory-2.5.3.dist-info/licenses/LICENSE&#x27;
adding &#x27;kfactory-2.5.3.dist-info/METADATA&#x27;
adding &#x27;kfactory-2.5.3.dist-info/WHEEL&#x27;
adding &#x27;kfactory-2.5.3.dist-info/entry_points.txt&#x27;
adding &#x27;kfactory-2.5.3.dist-info/top_level.txt&#x27;
adding &#x27;kfactory-2.5.3.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built kfactory-2.5.3-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/kfactory-2.5.3...OK
Repacking wheel as ./kfactory-2.5.3-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for kfactory-2.5.3-py3-none-any.whl
  - rapidfuzz&lt;4,&gt;=3.14.3 not satisfied by version 4.0.0</pre>

python313Packages.panphon
<pre>----------------------------------------------------------------------
Traceback (most recent call last):
  File &quot;/nix/store/d9813i38ci56mx35701n6yhq5v19q2gz-python3-3.13.18/lib/python3.13/test/test_support.py&quot;, line 874, in test_subprocess_traceback_is_cause
    self.assertEqual(len(result.failures), 1)
    ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^
AssertionError: 0 != 1

======================================================================
FAIL: test_subtests_reported_individually (test.test_support.TestIsolated.test_subtests_reported_individually)
----------------------------------------------------------------------
Traceback (most recent call last):
  File &quot;/nix/store/d9813i38ci56mx35701n6yhq5v19q2gz-python3-3.13.18/lib/python3.13/test/test_support.py&quot;, line 862, in test_subtests_reported_individually
    self.assertEqual(len(result.failures), 1)
    ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^
AssertionError: 0 != 1

----------------------------------------------------------------------
Ran 70 tests in 6.142s

FAILED (failures=14, errors=4, skipped=2)</pre>

python313Packages.rigour
<pre>unpacking source archive /nix/store/hbmlyf5dshxm633vi218fgv5xwpagxiw-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file &quot;source/tests/urls/test_compare.py&quot;
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built rigour-1.8.2-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for rigour-1.8.2-py3-none-any.whl
  - rapidfuzz&lt;4.0.0,&gt;=3.9.0 not satisfied by version 4.0.0</pre>

python313Packages.thefuzz
<pre>adding &#x27;thefuzz/fuzz.pyi&#x27;
adding &#x27;thefuzz/process.py&#x27;
adding &#x27;thefuzz/process.pyi&#x27;
adding &#x27;thefuzz/py.typed&#x27;
adding &#x27;thefuzz/utils.py&#x27;
adding &#x27;thefuzz/utils.pyi&#x27;
adding &#x27;thefuzz-0.22.1.dist-info/licenses/LICENSE.txt&#x27;
adding &#x27;thefuzz-0.22.1.dist-info/METADATA&#x27;
adding &#x27;thefuzz-0.22.1.dist-info/WHEEL&#x27;
adding &#x27;thefuzz-0.22.1.dist-info/top_level.txt&#x27;
adding &#x27;thefuzz-0.22.1.dist-info/zip-safe&#x27;
adding &#x27;thefuzz-0.22.1.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built thefuzz-0.22.1-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for thefuzz-0.22.1-py3-none-any.whl
  - rapidfuzz&lt;4.0.0,&gt;=3.0.0 not satisfied by version 4.0.0</pre>

python313Packages.torchao
<pre>    warnings.warn(

test/sparsity/test_wanda.py::TestWandaSparsifier::test_one_layer_mlp_2x4
test/sparsity/test_wanda.py::TestWandaSparsifier::test_one_layer_mlp_unstructured
test/sparsity/test_wanda.py::TestWandaSparsifier::test_prepare
test/sparsity/test_wanda.py::TestWandaSparsifier::test_squash_mask
test/sparsity/test_wanda.py::TestWandaSparsifier::test_two_layer_mlp_unstructured
test/sparsity/test_wanda.py::TestWandaSparsifier::test_two_layer_mlp_unstructured_custom_config
  /nix/store/fhx16dy9q2h7mqdabfnw5x8mgzg508mh-python3.13-torchao-0.18.0/lib/python3.13/site-packages/torchao/sparsity/wanda.py:75: DeprecationWarning: torch.ao.quantization is deprecated and will be removed in 2.10.
  For migrations of users:
  1. Eager mode quantization (torch.ao.quantization.quantize, torch.ao.quantization.quantize_dynamic), please migrate to use torchao eager mode quantize_ API instead
  2. FX graph mode quantization (torch.ao.quantization.quantize_fx.prepare_fx,torch.ao.quantization.quantize_fx.convert_fx, please migrate to use torchao pt2e quantization API instead (prepare_pt2e, convert_pt2e)
  3. pt2e quantization has been migrated to torchao (https://github.com/pytorch/ao/tree/main/torchao/quantization/pt2e)
  see https://github.com/pytorch/ao/issues/2259 for more details
    torch.ao.quantization.prepare(model, inplace=True)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/prototype/pat/test_pat_subset_mesh.py::TestPATSubsetDeviceMesh::test_subset_mesh_state_values_and_metrics - AssertionError: Scalars are not equal!
=== 1 failed, 1431 passed, 6861 skipped, 301 warnings in 4908.18s (1:21:48) ====</pre>

python314Packages.jarowinkler
<pre>writing manifest file &#x27;jarowinkler.egg-info/SOURCES.txt&#x27;
Copying jarowinkler.egg-info to build/bdist.linux-x86_64/wheel/./jarowinkler-2.0.1-py3.14.egg-info
running install_scripts
creating build/bdist.linux-x86_64/wheel/jarowinkler-2.0.1.dist-info/WHEEL
creating &#x27;/build/source/dist/.tmp-tobtsnzz/jarowinkler-2.0.1-py3-none-any.whl&#x27; and adding &#x27;build/bdist.linux-x86_64/wheel&#x27; to it
adding &#x27;jarowinkler/__init__.py&#x27;
adding &#x27;jarowinkler/__init__.pyi&#x27;
adding &#x27;jarowinkler/py.typed&#x27;
adding &#x27;jarowinkler-2.0.1.dist-info/licenses/LICENSE&#x27;
adding &#x27;jarowinkler-2.0.1.dist-info/METADATA&#x27;
adding &#x27;jarowinkler-2.0.1.dist-info/WHEEL&#x27;
adding &#x27;jarowinkler-2.0.1.dist-info/top_level.txt&#x27;
adding &#x27;jarowinkler-2.0.1.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built jarowinkler-2.0.1-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for jarowinkler-2.0.1-py3-none-any.whl</pre>

python314Packages.panphon
<pre>----------------------------------------------------------------------
Traceback (most recent call last):
  File &quot;/nix/store/phzh0ymkfypfmmcgcdmj6rhd73iypiax-python3-3.14.10/lib/python3.14/test/test_support.py&quot;, line 901, in test_subprocess_traceback_is_cause
    self.assertEqual(len(result.failures), 1)
    ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^
AssertionError: 0 != 1

======================================================================
FAIL: test_subtests_reported_individually (test.test_support.TestIsolated.test_subtests_reported_individually)
----------------------------------------------------------------------
Traceback (most recent call last):
  File &quot;/nix/store/phzh0ymkfypfmmcgcdmj6rhd73iypiax-python3-3.14.10/lib/python3.14/test/test_support.py&quot;, line 889, in test_subtests_reported_individually
    self.assertEqual(len(result.failures), 1)
    ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^
AssertionError: 0 != 1

----------------------------------------------------------------------
Ran 72 tests in 7.191s

FAILED (failures=14, errors=4, skipped=2)</pre>

python313Packages.unstructured
<pre>Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built unstructured-0.27.39-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/unstructured-0.27.39...OK
Repacking wheel as ./unstructured-0.27.39-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for unstructured-0.27.39-py3-none-any.whl
  - rapidfuzz&lt;4.0.0,&gt;=3.14.3 not satisfied by version 4.0.0</pre>

weblate
<pre>246.27s call     weblate/trans/tests/test_hooks.py::HooksViewTest::test_unauthenticated_hooks_skip_github_app_components
227.44s call     weblate/vcs/tests/test_vcs.py::VCSSubversionTest::test_upstream_changes
225.03s setup    weblate/formats/tests/test_formats.py::InnoSetupINIFormatTest::test_find
=========================== short test summary info ============================
FAILED weblate/trans/tests/test_imports.py::BackendImportTest::test_backend_avoids_unneeded_imports - subprocess.TimeoutExpired: Command &#x27;[&#x27;/nix/store/phzh0ymkfypfmmcgcdmj6rhd73...
FAILED weblate/utils/tests/test_celery.py::CeleryStartupTest::test_task_discovery_avoids_heavy_startup_imports - subprocess.TimeoutExpired: Command &#x27;[&#x27;/nix/store/phzh0ymkfypfmmcgcdmj6rhd73...
FAILED weblate/utils/tests/test_celery.py::CeleryStartupTest::test_tesserocr_import_in_task_thread - subprocess.TimeoutExpired: Command &#x27;[&#x27;/nix/store/phzh0ymkfypfmmcgcdmj6rhd73...
FAILED weblate/utils/tests/test_celery.py::CeleryStartupTest::test_url_loading_avoids_tesserocr_import - subprocess.TimeoutExpired: Command &#x27;[&#x27;/nix/store/phzh0ymkfypfmmcgcdmj6rhd73...
FAILED weblate/utils/tests/test_celery.py::CeleryStartupTest::test_url_loading_before_worker_fork - subprocess.TimeoutExpired: Command &#x27;[&#x27;/nix/store/phzh0ymkfypfmmcgcdmj6rhd73...
==== 5 failed, 10913 passed, 873 skipped, 51 warnings in 7931.33s (2:12:11) ====
stopping postgresql
waiting for server to shut down....2026-12-19 06:28:34.727 UTC [3785] LOG:  received fast shutdown request
2026-12-19 06:28:34.734 UTC [3785] LOG:  aborting any active transactions
2026-12-19 06:28:34.743 UTC [3785] LOG:  background worker &quot;logical replication launcher&quot; (PID 3794) exited with exit code 1
2026-12-19 06:28:34.743 UTC [3789] LOG:  shutting down
2026-12-19 06:28:34.746 UTC [3789] LOG:  checkpoint starting: shutdown immediate
..2026-12-19 06:28:36.788 UTC [3789] LOG:  checkpoint complete: wrote 1725 buffers (10.5%), wrote 8 SLRU buffers; 0 WAL file(s) added, 0 removed, 1 recycled; write=0.322 s, sync=1.699 s, total=2.045 s; sync files=589, longest=0.008 s, average=0.003 s; distance=17918 kB, estimate=36427 kB; lsn=0/4E8DC9D8, redo lsn=0/4E8DC9D8
2026-12-19 06:28:36.876 UTC [3785] LOG:  database system is shut down
 done
server stopped</pre>

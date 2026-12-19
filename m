From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.rapidfuzz: 3.14.7 -> 4.0.0
Date: Sat, 19 Dec 2026 05:48:02 +0000
Message-ID: <603980.c7861836776@nixpkgs.nixlore.dev>
In-Reply-To: <603980@nixpkgs.nixlore.dev>
References: <603980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603980#issuecomment-7861836776
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219054802.-KdiBKZvTreuiSpMcpN3Bnad1q7O75lRc5ac-EksRr8@z>

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 603980`
Commit: `fdcede57245990b4e2fe87db671a00592f179780`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- python313Packages.paddleocr

  :x: 27 packages failed to build:

- angr-management
- azure-cli-extensions.rdbms-connect
- calibre-web
- inventree-part-import
- librelane
- mov-cli
- mycli
- paperless-ngx
- python313Packages.comicapi
- python313Packages.epitran
- python313Packages.gdsfactory
- python313Packages.jarowinkler
- python313Packages.kfactory
- python313Packages.panphon
- python313Packages.rigour
- python313Packages.thefuzz
- python313Packages.unstructured
- python314Packages.comicapi
- python314Packages.epitran
- python314Packages.jarowinkler
- python314Packages.panphon
- python314Packages.rigour
- python314Packages.thefuzz
- python314Packages.unstructured
- tandoor-recipes
- unstructured-api
- whichllm

  :white_check_mark: 124 packages built:

- apostrophe
- atomic-operator
- carburetor
- changedetection-io
- creds
- eyewitness
- frigate
- gnome-pass-search-provider
- graphify
- gruut
- home-assistant-custom-components.closest_intent
- ibus-engines.uniemoji
- instawow
- inventree
- knowsmore
- mealie
- minimax-mcp
- minuspod
- mokuro
- mvt
- nocturne
- osc-cli
- ossia-score
- owocr
- pdfding
- poetry
- poetryPlugins.poeblix
- poetryPlugins.poetry-plugin-export
- poetryPlugins.poetry-plugin-migrate
- poetryPlugins.poetry-plugin-shell
- poetryPlugins.poetry-plugin-up
- portprotonqt
- puddletag
- pynitrokey
- pyradio
- python313Packages.attacut
- python313Packages.autofaiss
- python313Packages.avwx-engine
- python313Packages.cleo
- python313Packages.cltk
- python313Packages.codecarbon
- python313Packages.deepface
- python313Packages.edgartools
- python313Packages.executorch
- python313Packages.fire
- python313Packages.fuzzywuzzy
- python313Packages.gruut
- python313Packages.jiwer
- python313Packages.levenshtein
- python313Packages.llama-stack-client
- python313Packages.manga-ocr
- python313Packages.nkdfu
- python313Packages.pdf2docx
- python313Packages.pydeprecate
- python313Packages.pynitrokey
- python313Packages.pytorch-bench
- python313Packages.rapidfuzz
- python313Packages.ssg
- python313Packages.stix2
- python313Packages.supervision
- python313Packages.syncedlyrics
- python313Packages.torchao
- python313Packages.trackers
- python313Packages.translate-toolkit
- python313Packages.translation-finder
- python313Packages.trytond
- python313Packages.unsloth
- python313Packages.unsloth-zoo
- python313Packages.unstructured-inference
- python313Packages.videocr
- python313Packages.weblate-language-data
- python313Packages.wiktextract
- python314Packages.attacut
- python314Packages.autofaiss
- python314Packages.avwx-engine
- python314Packages.cleo
- python314Packages.cltk
- python314Packages.codecarbon
- python314Packages.deepface
- python314Packages.edgartools
- python314Packages.executorch
- python314Packages.fire
- python314Packages.fuzzywuzzy
- python314Packages.gruut
- python314Packages.jiwer
- python314Packages.levenshtein
- python314Packages.llama-stack-client
- python314Packages.manga-ocr
- python314Packages.nkdfu
- python314Packages.pdf2docx
- python314Packages.pydeprecate
- python314Packages.pynitrokey
- python314Packages.pytorch-bench
- python314Packages.rapidfuzz
- python314Packages.ssg
- python314Packages.stix2
- python314Packages.supervision
- python314Packages.syncedlyrics
- python314Packages.torchao
- python314Packages.trackers
- python314Packages.translate-toolkit
- python314Packages.translation-finder
- python314Packages.trytond
- python314Packages.unsloth
- python314Packages.unsloth-zoo
- python314Packages.unstructured-inference
- python314Packages.videocr
- python314Packages.weblate-language-data
- python314Packages.wiktextract
- rapidfuzz-cpp
- reproto
- rimsort
- spotdl
- streamcontroller
- streamrip
- tauon
- tractor
- trytond
- tts
- typ2docx
- ulauncher
- weblate
- wordbook
- xsstrike

---

Error logs: `x86_64-linux`

librelane
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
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
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for librelane-3.0.17-py3-none-any.whl
  - rapidfuzz&lt;4,&gt;=3.9.0 not satisfied by version 4.0.0</pre>

mycli
<pre>adding &#x27;mycli-2.20.0.dist-info/licenses/AUTHORS.rst&#x27;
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
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for mycli-2.20.0-py3-none-any.whl
  - rapidfuzz~=3.14.5 not satisfied by version 4.0.0</pre>

python313Packages.comicapi
<pre>adding &#x27;comicapi/data/publishers.json&#x27;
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
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for comicapi-3.2.0-py3-none-any.whl
  - rapidfuzz&lt;4.0.0,&gt;=2.12.0 not satisfied by version 4.0.0</pre>

python313Packages.jarowinkler
<pre>running install_scripts
creating build/bdist.linux-x86_64/wheel/jarowinkler-2.0.1.dist-info/WHEEL
creating &#x27;/build/source/dist/.tmp-vgyaow4i/jarowinkler-2.0.1-py3-none-any.whl&#x27; and adding &#x27;build/bdist.linux-x86_64/wheel&#x27; to it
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
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for jarowinkler-2.0.1-py3-none-any.whl
  - rapidfuzz&lt;4.0.0,&gt;=3.5.2 not satisfied by version 4.0.0</pre>

python313Packages.kfactory
<pre>adding &#x27;kfactory/widgets/interactive.py&#x27;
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
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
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
Ran 70 tests in 3.973s

FAILED (failures=14, errors=4, skipped=2)</pre>

python313Packages.rigour
<pre>Running phase: updateAutotoolsGnuConfigScriptsPhase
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
* Building wheel...
Successfully built rigour-1.8.2-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for rigour-1.8.2-py3-none-any.whl
  - rapidfuzz&lt;4.0.0,&gt;=3.9.0 not satisfied by version 4.0.0</pre>

python313Packages.thefuzz
<pre>adding &#x27;thefuzz/process.py&#x27;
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
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for thefuzz-0.22.1-py3-none-any.whl
  - rapidfuzz&lt;4.0.0,&gt;=3.0.0 not satisfied by version 4.0.0</pre>

python313Packages.unstructured
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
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
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for unstructured-0.27.39-py3-none-any.whl
  - rapidfuzz&lt;4.0.0,&gt;=3.14.3 not satisfied by version 4.0.0</pre>

python314Packages.jarowinkler
<pre>running install_scripts
creating build/bdist.linux-x86_64/wheel/jarowinkler-2.0.1.dist-info/WHEEL
creating &#x27;/build/source/dist/.tmp-il0sw2l9/jarowinkler-2.0.1-py3-none-any.whl&#x27; and adding &#x27;build/bdist.linux-x86_64/wheel&#x27; to it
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
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for jarowinkler-2.0.1-py3-none-any.whl
  - rapidfuzz&lt;4.0.0,&gt;=3.5.2 not satisfied by version 4.0.0</pre>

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
Ran 72 tests in 4.553s

FAILED (failures=14, errors=4, skipped=2)</pre>

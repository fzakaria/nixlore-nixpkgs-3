From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.rapidfuzz: 4.0.0 -> 4.0.1
Date: Wed, 23 Dec 2026 00:08:22 +0000
Message-ID: <605818.c7972864558@nixpkgs.nixlore.dev>
In-Reply-To: <605818@nixpkgs.nixlore.dev>
References: <605818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605818#issuecomment-7972864558
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 605818`
Commit: `9139cced8c7e902dc547f65cad5e48a5ee45532b`

---
### `x86_64-linux`

  ⏩ 1 package marked as broken and skipped:

- python313Packages.paddleocr

  ❌ 4 packages failed to build:

- python313Packages.epitran
- python313Packages.panphon
- python314Packages.epitran
- python314Packages.panphon

  ✅ 146 packages built:

- atomic-operator
- carburetor
- calibre-web
- creds
- angr-management
- azure-cli-extensions.rdbms-connect
- changedetection-io
- gnome-pass-search-provider
- graphify
- gruut
- home-assistant-custom-components.closest_intent
- ibus-engines.uniemoji
- instawow
- eyewitness
- inventree-part-import
- knowsmore
- librelane
- frigate
- minimax-mcp
- minuspod
- mokuro
- inventree
- mvt
- dispatcharr
- mycli
- osc-cli
- nocturne
- apostrophe
- pdfding
- owocr
- mealie
- mov-cli
- poetry
- poetryPlugins.poeblix
- poetryPlugins.poetry-plugin-shell
- poetryPlugins.poetry-plugin-up
- puddletag
- pynitrokey
- pyradio
- poetryPlugins.poetry-plugin-export
- poetryPlugins.poetry-plugin-migrate
- python313Packages.attacut
- python313Packages.cleo
- python313Packages.autofaiss
- python313Packages.avwx-engine
- paperless-ngx
- python313Packages.comicapi
- python313Packages.edgartools
- python313Packages.codecarbon
- python313Packages.fire
- python313Packages.fuzzywuzzy
- python313Packages.executorch
- portprotonqt
- python313Packages.gruut
- python313Packages.jiwer
- python313Packages.kfactory
- python313Packages.levenshtein
- python313Packages.llama-stack-client
- python313Packages.manga-ocr
- python313Packages.nkdfu
- python313Packages.gdsfactory
- python313Packages.cltk
- python313Packages.pydeprecate
- python313Packages.pynitrokey
- python313Packages.pdf2docx
- python313Packages.rapidfuzz
- python313Packages.ssg
- python313Packages.pytorch-bench
- python313Packages.supervision
- python313Packages.syncedlyrics
- python313Packages.stix2
- python313Packages.thefuzz
- python313Packages.torchao
- python313Packages.trackers
- python313Packages.translation-finder
- python313Packages.translate-toolkit
- python313Packages.rigour
- python313Packages.trytond
- python313Packages.unsloth
- python313Packages.jarowinkler
- python313Packages.unsloth-zoo
- python313Packages.weblate-language-data
- python313Packages.videocr
- python313Packages.wiktextract
- python314Packages.autofaiss
- python314Packages.attacut
- python314Packages.cleo
- python314Packages.avwx-engine
- python313Packages.unstructured-inference
- python314Packages.comicapi
- python314Packages.codecarbon
- python314Packages.edgartools
- python313Packages.unstructured
- python314Packages.fire
- python314Packages.fuzzywuzzy
- python314Packages.gruut
- python314Packages.jarowinkler
- python314Packages.jiwer
- python314Packages.levenshtein
- python314Packages.llama-stack-client
- python314Packages.manga-ocr
- python314Packages.nkdfu
- python313Packages.deepface
- python314Packages.deepface
- python314Packages.pdf2docx
- python314Packages.pynitrokey
- python314Packages.rapidfuzz
- python314Packages.pytorch-bench
- python314Packages.ssg
- python314Packages.stix2
- python314Packages.supervision
- python314Packages.syncedlyrics
- python314Packages.thefuzz
- python314Packages.torchao
- python314Packages.trackers
- python314Packages.translate-toolkit
- python314Packages.translation-finder
- python314Packages.rigour
- python314Packages.trytond
- python314Packages.unsloth
- python314Packages.pydeprecate
- python314Packages.unsloth-zoo
- python314Packages.executorch
- python314Packages.videocr
- python314Packages.wiktextract
- python314Packages.weblate-language-data
- reproto
- spotdl
- streamcontroller
- streamrip
- python314Packages.unstructured-inference
- tauon
- tractor
- trytond
- python314Packages.cltk
- python314Packages.unstructured
- typ2docx
- ulauncher
- tts
- whichllm
- wordbook
- xsstrike
- rimsort
- unstructured-api
- tandoor-recipes
- weblate

---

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
Ran 70 tests in 4.977s

FAILED (failures=14, errors=4, skipped=2)</pre>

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
Ran 72 tests in 4.026s

FAILED (failures=14, errors=4, skipped=2)</pre>

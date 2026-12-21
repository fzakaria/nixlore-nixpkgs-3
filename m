From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rapidfuzz-cpp: 4.0.0 -> 4.1.0
Date: Mon, 21 Dec 2026 16:51:23 +0000
Message-ID: <605243.c7919696209@nixpkgs.nixlore.dev>
In-Reply-To: <605243@nixpkgs.nixlore.dev>
References: <605243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605243#issuecomment-7919696209
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 605243`
Commit: `0fba4c515004518a11c7055f9c2c30250be5ccf5`

---
### `x86_64-linux`

  ⏩ 1 package marked as broken and skipped:

- python313Packages.paddleocr

  ❌ 9 packages failed to build:

- python313Packages.panphon
- python313Packages.epitran
- python314Packages.panphon
- python314Packages.epitran
- python314Packages.cltk
- python314Packages.unstructured
- tts
- unstructured-api
- owocr

  ✅ 143 packages built:

- home-assistant-custom-components.closest_intent
- inventree-part-import
- osc-cli
- creds
- ossia-score
- graphify
- mvt
- poetry
- minimax-mcp
- gnome-pass-search-provider
- ibus-engines.uniemoji
- minuspod
- instawow
- pyradio
- puddletag
- atomic-operator
- calibre-web
- python313Packages.avwx-engine
- carburetor
- mov-cli
- portprotonqt
- nocturne
- mycli
- azure-cli-extensions.rdbms-connect
- mokuro
- python313Packages.cleo
- poetryPlugins.poetry-plugin-shell
- poetryPlugins.poetry-plugin-export
- knowsmore
- angr-management
- gruut
- poetryPlugins.poetry-plugin-up
- python313Packages.comicapi
- poetryPlugins.poetry-plugin-migrate
- python313Packages.levenshtein
- eyewitness
- python313Packages.kfactory
- changedetection-io
- pynitrokey
- frigate
- poetryPlugins.poeblix
- python313Packages.gruut
- python313Packages.jiwer
- python313Packages.rapidfuzz
- pdfding
- python313Packages.stix2
- python313Packages.rigour
- python313Packages.syncedlyrics
- python313Packages.fuzzywuzzy
- python313Packages.thefuzz
- apostrophe
- python313Packages.translate-toolkit
- python313Packages.fire
- python313Packages.autofaiss
- python313Packages.edgartools
- python313Packages.ssg
- python313Packages.trytond
- python313Packages.translation-finder
- python313Packages.weblate-language-data
- python313Packages.videocr
- python313Packages.llama-stack-client
- python314Packages.autofaiss
- python314Packages.cleo
- python313Packages.torchao
- python313Packages.unsloth-zoo
- python314Packages.comicapi
- python313Packages.nkdfu
- python313Packages.wiktextract
- librelane
- python313Packages.attacut
- python314Packages.fire
- python314Packages.fuzzywuzzy
- python314Packages.jarowinkler
- python314Packages.jiwer
- python314Packages.levenshtein
- python314Packages.edgartools
- python313Packages.pynitrokey
- python314Packages.nkdfu
- python313Packages.unsloth
- python313Packages.manga-ocr
- python313Packages.jarowinkler
- python314Packages.attacut
- python314Packages.manga-ocr
- python314Packages.rapidfuzz
- python313Packages.executorch
- python314Packages.ssg
- python314Packages.stix2
- inventree
- python314Packages.syncedlyrics
- python314Packages.thefuzz
- python314Packages.deepface
- python314Packages.llama-stack-client
- mealie
- python313Packages.pydeprecate
- python314Packages.avwx-engine
- python314Packages.rigour
- paperless-ngx
- python313Packages.supervision
- python314Packages.pynitrokey
- python313Packages.trackers
- python314Packages.translation-finder
- python314Packages.videocr
- rapidfuzz-cpp
- python314Packages.pdf2docx
- python314Packages.translate-toolkit
- python313Packages.pdf2docx
- python314Packages.wiktextract
- reproto
- python314Packages.gruut
- python314Packages.torchao
- tractor
- python314Packages.executorch
- streamrip
- trytond
- python314Packages.trytond
- typ2docx
- ulauncher
- whichllm
- spotdl
- python314Packages.pydeprecate
- python314Packages.supervision
- python314Packages.trackers
- python314Packages.unsloth-zoo
- python314Packages.unsloth
- python313Packages.deepface
- python314Packages.weblate-language-data
- rimsort
- streamcontroller
- xsstrike
- wordbook
- python313Packages.codecarbon
- python314Packages.codecarbon
- python314Packages.pytorch-bench
- python313Packages.pytorch-bench
- tandoor-recipes
- tauon
- python313Packages.cltk
- python313Packages.unstructured
- weblate
- python314Packages.unstructured-inference
- python313Packages.unstructured-inference
- python313Packages.gdsfactory
- dispatcharr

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
Ran 70 tests in 4.893s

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
Ran 72 tests in 6.186s

FAILED (failures=14, errors=4, skipped=2)</pre>

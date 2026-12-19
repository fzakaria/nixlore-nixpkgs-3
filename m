From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python3Packages.rapidfuzz: 3.14.7 -> 4.0.0
Date: Sat, 19 Dec 2026 22:24:41 +0000
Message-ID: <603980.c7875800902@nixpkgs.nixlore.dev>
In-Reply-To: <603980@nixpkgs.nixlore.dev>
References: <603980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603980#issuecomment-7875800902
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 603980`
Commit: `1be69cfd6f465a21df52e83c4c1804e28d983b5d`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- python313Packages.paddleocr

  :x: 10 packages failed to build:

- owocr
- python313Packages.epitran
- python313Packages.gdsfactory
- python313Packages.panphon
- python314Packages.cltk
- python314Packages.epitran
- python314Packages.panphon
- python314Packages.unstructured
- tts
- unstructured-api

  :white_check_mark: 141 packages built:

- angr-management
- apostrophe
- atomic-operator
- azure-cli-extensions.rdbms-connect
- calibre-web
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
- inventree-part-import
- knowsmore
- librelane
- mealie
- minimax-mcp
- minuspod
- mokuro
- mov-cli
- mvt
- mycli
- nocturne
- osc-cli
- ossia-score
- paperless-ngx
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
- python313Packages.comicapi
- python313Packages.deepface
- python313Packages.edgartools
- python313Packages.executorch
- python313Packages.fire
- python313Packages.fuzzywuzzy
- python313Packages.gruut
- python313Packages.jarowinkler
- python313Packages.jiwer
- python313Packages.kfactory
- python313Packages.levenshtein
- python313Packages.llama-stack-client
- python313Packages.manga-ocr
- python313Packages.nkdfu
- python313Packages.pdf2docx
- python313Packages.pydeprecate
- python313Packages.pynitrokey
- python313Packages.pytorch-bench
- python313Packages.rapidfuzz
- python313Packages.rigour
- python313Packages.ssg
- python313Packages.stix2
- python313Packages.supervision
- python313Packages.syncedlyrics
- python313Packages.thefuzz
- python313Packages.torchao
- python313Packages.trackers
- python313Packages.translate-toolkit
- python313Packages.translation-finder
- python313Packages.trytond
- python313Packages.unsloth
- python313Packages.unsloth-zoo
- python313Packages.unstructured
- python313Packages.unstructured-inference
- python313Packages.videocr
- python313Packages.weblate-language-data
- python313Packages.wiktextract
- python314Packages.attacut
- python314Packages.autofaiss
- python314Packages.avwx-engine
- python314Packages.cleo
- python314Packages.codecarbon
- python314Packages.comicapi
- python314Packages.deepface
- python314Packages.edgartools
- python314Packages.executorch
- python314Packages.fire
- python314Packages.fuzzywuzzy
- python314Packages.gruut
- python314Packages.jarowinkler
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
- python314Packages.rigour
- python314Packages.ssg
- python314Packages.stix2
- python314Packages.supervision
- python314Packages.syncedlyrics
- python314Packages.thefuzz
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
- tandoor-recipes
- tauon
- tractor
- trytond
- typ2docx
- ulauncher
- weblate
- whichllm
- wordbook
- xsstrike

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
Ran 70 tests in 4.375s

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
Ran 72 tests in 4.941s

FAILED (failures=14, errors=4, skipped=2)</pre>

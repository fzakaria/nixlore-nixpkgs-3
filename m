From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ocrmypdf: 17.15.1 -> 17.16.0
Date: Sat, 26 Dec 2026 03:10:20 +0000
Message-ID: <607371.c8083190896@nixpkgs.nixlore.dev>
In-Reply-To: <607371@nixpkgs.nixlore.dev>
References: <607371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607371#issuecomment-8083190896
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 607371`
Commit: `879306cd1bac8bdd8a16eb5f5b5acbea465e48dc`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- scantpaper

  ✅ 2 packages built:

- ocrmypdf (python314Packages.ocrmypdf)
- paperless-ngx

---

scantpaper
<pre>  /build/source/scantpaper/imageview.py:478: DeprecationWarning: Gtk.StyleContext.get_background_color is deprecated
    bgcol = style.get_background_color(Gtk.StateFlags.NORMAL)

scantpaper/tests/test_simplelist.py::test_error
  /build/source/scantpaper/simplelist.py:58: UserWarning: column type &#x27;new&#x27; has no &#x27;type&#x27; field; did you create a custom column type incorrectly?
  limping along with &#x27;&lt;class &#x27;str&#x27;&gt;&#x27;
    warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
================================ tests coverage ================================
_______________ coverage: platform linux, python 3.14.11-final-0 _______________

Coverage HTML written to dir htmlcov
Required test coverage of 98% reached. Total coverage: 98.93%
=========================== short test summary info ============================
FAILED scantpaper/tests/test_1162_save_multipage_pdf.py::test_save_multipage_pdf - AssertionError: no other fonts embedded in multipage PDF
FAILED scantpaper/tests/test_211_tools.py::test_analyse_blank - IndexError: list index out of range
FAILED scantpaper/tests/test_211_tools.py::test_analyse_dark - IndexError: list index out of range
FAILED scantpaper/tests/test_411_tesseract.py::test_tesseract_in_thread - AssertionError: Tesseract returned &quot;The&quot;
= 4 failed, 975 passed, 1 skipped, 4 xfailed, 1 xpassed, 847 warnings in 324.58s (0:05:24) =</pre>

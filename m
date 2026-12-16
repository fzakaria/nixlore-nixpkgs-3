From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.ocrmypdf: 17.14.2 -> 17.15.1
Date: Wed, 16 Dec 2026 23:10:06 +0000
Message-ID: <602577.c7788798041@nixpkgs.nixlore.dev>
In-Reply-To: <602577@nixpkgs.nixlore.dev>
References: <602577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602577#issuecomment-7788798041
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 602577`
Commit: `9d32eeb39a3ef7752de2d9eeb8680fe1bbb0d632`

---
### `x86_64-linux`

  ⏩ 2 packages present in ofBorg's evaluation, but not found in the checkout:

- python314Packages.sane
- python315Packages.sane

  ❌ 1 package failed to build:

- scantpaper

  ✅ 5 packages built:

- python314Packages.python-sane
- python315Packages.python-sane
- ocrmypdf (python314Packages.ocrmypdf)
- ocrfeeder
- paperless-ngx

---

scantpaper
<pre>
scantpaper/tests/test_imageview.py::test_imageview_draw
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
Required test coverage of 98% reached. Total coverage: 98.93%
=========================== short test summary info ============================
FAILED scantpaper/tests/test_211_tools.py::test_analyse_blank - IndexError: list index out of range
FAILED scantpaper/tests/test_211_tools.py::test_analyse_dark - IndexError: list index out of range
= 2 failed, 977 passed, 1 skipped, 5 xfailed, 842 warnings in 301.37s (0:05:01) =</pre>

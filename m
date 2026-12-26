From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ocrmypdf: 17.15.1 -> 17.16.0
Date: Sat, 26 Dec 2026 03:18:52 +0000
Message-ID: <607371.c8083340784@nixpkgs.nixlore.dev>
In-Reply-To: <607371@nixpkgs.nixlore.dev>
References: <607371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607371#issuecomment-8083340784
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
<pre>scantpaper/tests/test_04_page.py ......                                  [  3%]
scantpaper/tests/test_052_dialog_save.py ..............                  [  5%]
scantpaper/tests/test_053_dialog_multiplemessage.py .                    [  5%]
scantpaper/tests/test_05_dialog.py ........                              [  5%]
scantpaper/tests/test_0601_dialog_scan.py ........                       [  6%]
scantpaper/tests/test_0608_dialog_scan.py .......                        [  7%]
scantpaper/tests/test_06093_dialog_scan.py ...                           [  7%]
scantpaper/tests/test_06097_dialog_scan.py .                             [  7%]
scantpaper/tests/test_06098_dialog_scan.py .                             [  8%]
scantpaper/tests/test_06099_dialog_scan.py ............................. [ 10%]
.......                                                                  [ 11%]
scantpaper/tests/test_0610_dialog_scan_sane.py ............x............ [ 14%]
.                                                                        [ 14%]
scantpaper/tests/test_06182_dialog_scan_sane.py .........                [ 15%]
scantpaper/tests/test_06198_dialog_scan_sane.py .                        [ 15%]
scantpaper/tests/test_06199_dialog_scan_sane.py ...                      [ 15%]
scantpaper/tests/test_0621_dialog_scan_edit_save.py ...                  [ 15%]
scantpaper/tests/test_06_crop_dialog.py ..                               [ 16%]
scantpaper/tests/test_07_dialog_renumber.py .........                    [ 17%]
scantpaper/tests/test_0821_frontend_image_sane.py ..../nix/store/11aaqg9hc101q3r4ca9icin50h1v46ml-pytest-check-hook/nix-support/setup-hook: line 23:   524 Segmentation fault         (core dumped) /nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11/bin/python3.14 &quot;${flagsArray[@]}&quot;</pre>

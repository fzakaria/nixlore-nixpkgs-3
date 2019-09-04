From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_meson:_0.50.1_=E2=86=92_0.51.2?=
Date: Wed, 04 Sep 2019 13:44:21 +0000
Message-ID: <67596.c527907146@nixpkgs.nixlore.dev>
In-Reply-To: <67596@nixpkgs.nixlore.dev>
References: <67596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67596#issuecomment-527907146
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hydra shows [SDL on darwin](https://hydra.nixos.org/build/99724068) as a new breakage due to meson, but I haven't looked how many packages get transitively affected there.
```
applying patch /nix/store/zdk6szyq326hbgqqpmsynf3f2fi0s0x9-fix-objc-linking.patch
patching file mesonbuild/environment.py
Hunk #1 FAILED at 795.
Hunk #2 FAILED at 822.
2 out of 2 hunks FAILED -- saving rejects to file mesonbuild/environment.py.rej
builder for '/nix/store/hbcrbwi35vpacbyf1vnds6glhkc8akr0-meson-0.51.2.drv' failed with exit code 1
```

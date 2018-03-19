From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gobjectIntrospection: fix incorrect GIR shared library paths
Date: Mon, 19 Mar 2018 17:29:41 +0000
Message-ID: <37381.c374297946@nixpkgs.nixlore.dev>
In-Reply-To: <37381@nixpkgs.nixlore.dev>
References: <37381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37381#issuecomment-374297946
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37381&attempt_id=8164ecb9-89f6-4955-9c8c-b885a81e71d2)

Attempted: gobjectIntrospection

Partial log (click to expand)
```
setting SOURCE_DATE_EPOCH to timestamp 1506947095 of file gobject-introspection-1.54.1/win32/vs15/gi-version-paths.props
patching sources
applying patch /nix/store/k10r0g0hgm9nyhdp63mxkix9lnylfc7v-absolute_shlib_path.patch
patching file giscanner/scannermain.py
patching file giscanner/shlibs.py
Hunk #3 FAILED at 127.
1 out of 3 hunks FAILED -- saving rejects to file giscanner/shlibs.py.rej
patching file giscanner/utils.py
builder for '/nix/store/v4pfx8g89msklqyyzlk1vv7ckc4jaslk-gobject-introspection-1.54.1.drv' failed with exit code 1
error: build of '/nix/store/v4pfx8g89msklqyyzlk1vv7ckc4jaslk-gobject-introspection-1.54.1.drv' failed
```

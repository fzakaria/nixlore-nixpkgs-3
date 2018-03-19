From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gobjectIntrospection: fix incorrect GIR shared library paths
Date: Mon, 19 Mar 2018 17:29:37 +0000
Message-ID: <37381.c374297927@nixpkgs.nixlore.dev>
In-Reply-To: <37381@nixpkgs.nixlore.dev>
References: <37381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37381#issuecomment-374297927
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37381&attempt_id=6221dc33-1e17-4b4f-8c88-300ebb3faaeb)

Attempted: gobjectIntrospection

Partial log (click to expand)
```
setting SOURCE_DATE_EPOCH to timestamp 1506947095 of file gobject-introspection-1.54.1/win32/vs15/gi-version-paths.props
patching sources
applying patch /nix/store/llg86j1c6wy95wzfj2h7y5qaac842nd8-absolute_shlib_path.patch
patching file giscanner/scannermain.py
patching file giscanner/shlibs.py
Hunk #3 FAILED at 127.
1 out of 3 hunks FAILED -- saving rejects to file giscanner/shlibs.py.rej
patching file giscanner/utils.py
builder for '/nix/store/dmhsmd9wbccq5mgp6bm3cg9amlg2balw-gobject-introspection-1.54.1.drv' failed with exit code 1
error: build of '/nix/store/dmhsmd9wbccq5mgp6bm3cg9amlg2balw-gobject-introspection-1.54.1.drv' failed
```

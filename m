From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_vala=5F0=5F38:_0.38.4_=E2=86=92_0.38.8?=
Date: Thu, 08 Mar 2018 01:26:18 +0000
Message-ID: <36469.c371345679@nixpkgs.nixlore.dev>
In-Reply-To: <36469@nixpkgs.nixlore.dev>
References: <36469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36469#issuecomment-371345679
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36469&attempt_id=e8c04dae-4e4e-4842-87fa-e48951fbe9db)

Partial log (click to expand)
```
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/ci6nsvha2fmj48fgq3z9ynm0smy36sxv-vala-0.38.8/lib  /nix/store/ci6nsvha2fmj48fgq3z9ynm0smy36sxv-vala-0.38.8/bin 
patching script interpreter paths in /nix/store/ci6nsvha2fmj48fgq3z9ynm0smy36sxv-vala-0.38.8
/nix/store/ci6nsvha2fmj48fgq3z9ynm0smy36sxv-vala-0.38.8/bin/vala-gen-introspect-0.38: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-vala-0.38.8.drv-0 in /nix/store/ci6nsvha2fmj48fgq3z9ynm0smy36sxv-vala-0.38.8...
shrinking RPATHs of ELF executables and libraries in /nix/store/lchax7l1w0zw5xgwihiy1vfnd340pi5c-vala-0.38.8-devdoc
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/lchax7l1w0zw5xgwihiy1vfnd340pi5c-vala-0.38.8-devdoc
checking for references to /tmp/nix-build-vala-0.38.8.drv-0 in /nix/store/lchax7l1w0zw5xgwihiy1vfnd340pi5c-vala-0.38.8-devdoc...
/nix/store/ci6nsvha2fmj48fgq3z9ynm0smy36sxv-vala-0.38.8
```

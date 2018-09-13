From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-update: fix darwin build
Date: Thu, 13 Sep 2018 20:53:01 +0000
Message-ID: <46625.c421149343@nixpkgs.nixlore.dev>
In-Reply-To: <46625@nixpkgs.nixlore.dev>
References: <46625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46625#issuecomment-421149343
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46625&attempt_id=f2feea62-5a0c-4b70-8fb3-d08ba70ea52c)

Attempted: cargo-update

Partial log (click to expand)
```
warning: redundant linker flag specified for library `ssl`

warning: redundant linker flag specified for library `z`

installing
post-installation fixup
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/ffvmydvhcc86zrkky1wap9wv62hy4b0q-cargo-update-1.5.2/lib  /nix/store/ffvmydvhcc86zrkky1wap9wv62hy4b0q-cargo-update-1.5.2/bin
patching script interpreter paths in /nix/store/ffvmydvhcc86zrkky1wap9wv62hy4b0q-cargo-update-1.5.2
/nix/store/ffvmydvhcc86zrkky1wap9wv62hy4b0q-cargo-update-1.5.2
```

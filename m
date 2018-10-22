From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zstd: 1.3.6 -> 1.3.7
Date: Mon, 22 Oct 2018 22:29:19 +0000
Message-ID: <48846.c432013708@nixpkgs.nixlore.dev>
In-Reply-To: <48846@nixpkgs.nixlore.dev>
References: <48846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48846#issuecomment-432013708
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48846&attempt_id=2d928fcf-8085-4420-b449-c8a030ba1f70)

Attempted: zstd

Partial log (click to expand)
```
make[1]: Leaving directory '/private/tmp/nix-build-zstd-1.3.7.drv-0/source/programs'
post-installation fixup
gzipping man pages under /nix/store/nrvvjj5bsiw0i76ckrfl4ql569p6npjq-zstd-1.3.7/share/man/
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/nrvvjj5bsiw0i76ckrfl4ql569p6npjq-zstd-1.3.7/lib  /nix/store/nrvvjj5bsiw0i76ckrfl4ql569p6npjq-zstd-1.3.7/bin
patching script interpreter paths in /nix/store/nrvvjj5bsiw0i76ckrfl4ql569p6npjq-zstd-1.3.7
/nix/store/nrvvjj5bsiw0i76ckrfl4ql569p6npjq-zstd-1.3.7/bin/zstdgrep: interpreter directive changed from "/bin/sh" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/sh"
/nix/store/nrvvjj5bsiw0i76ckrfl4ql569p6npjq-zstd-1.3.7/bin/zstdless: interpreter directive changed from "/bin/sh" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/sh"
/nix/store/nrvvjj5bsiw0i76ckrfl4ql569p6npjq-zstd-1.3.7/lib/libzstd.1.3.7.dylib: fixing dylib
/nix/store/nrvvjj5bsiw0i76ckrfl4ql569p6npjq-zstd-1.3.7
```

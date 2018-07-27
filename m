From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] universal-ctags: 2018-01-0 -> 2018-07-23
Date: Fri, 27 Jul 2018 13:32:36 +0000
Message-ID: <44150.c408419412@nixpkgs.nixlore.dev>
In-Reply-To: <44150@nixpkgs.nixlore.dev>
References: <44150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44150#issuecomment-408419412
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44150&attempt_id=e9e2c6b7-75c9-4cc7-99f7-09c97fb20ab6)

Attempted: universal-ctags

Partial log (click to expand)
```
 /nix/store/qm5zn979n56z1vwhf3wh1r7zkw6z581j-coreutils-8.29/bin/mkdir -p '/nix/store/bcnc8kwyrg8s7j2p9x8pwrvgbyjlb8d8-universal-ctags-2018-07-23/share/man/man7'
 /nix/store/qm5zn979n56z1vwhf3wh1r7zkw6z581j-coreutils-8.29/bin/install -c -m 644 man/ctags-incompatibilities.7 man/ctags-optlib.7 '/nix/store/bcnc8kwyrg8s7j2p9x8pwrvgbyjlb8d8-universal-ctags-2018-07-23/share/man/man7'
make[2]: Leaving directory '/private/tmp/nix-build-universal-ctags-2018-07-23.drv-0/source'
make[1]: Leaving directory '/private/tmp/nix-build-universal-ctags-2018-07-23.drv-0/source'
post-installation fixup
gzipping man pages under /nix/store/bcnc8kwyrg8s7j2p9x8pwrvgbyjlb8d8-universal-ctags-2018-07-23/share/man/
strip is /nix/store/sixx1lfy97125f6hxymbwn64cb8z62p3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/bcnc8kwyrg8s7j2p9x8pwrvgbyjlb8d8-universal-ctags-2018-07-23/bin
patching script interpreter paths in /nix/store/bcnc8kwyrg8s7j2p9x8pwrvgbyjlb8d8-universal-ctags-2018-07-23
/nix/store/bcnc8kwyrg8s7j2p9x8pwrvgbyjlb8d8-universal-ctags-2018-07-23
```

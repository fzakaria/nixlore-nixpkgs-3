From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uftp: 4.9.4 -> 4.9.5
Date: Wed, 28 Feb 2018 04:59:16 +0000
Message-ID: <36073.c369122041@nixpkgs.nixlore.dev>
In-Reply-To: <36073@nixpkgs.nixlore.dev>
References: <36073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36073#issuecomment-369122041
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36073&attempt_id=760b9ac8-e85b-41f6-9074-4427f1f66a7e)

Partial log (click to expand)
```
clang  -g -Wall -DHAS_GETIFADDRS   -o uftp_keymgt uftp_keymgt.o uftp_common.o encrypt_openssl.o -lc -lm -lcrypto
installing
post-installation fixup
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/a3qh6zml4r233i6a12887w2jh5zr79ci-uftp-4.9.5/bin
patching script interpreter paths in /nix/store/a3qh6zml4r233i6a12887w2jh5zr79ci-uftp-4.9.5
gzipping man pages under /nix/store/c634bpsh2ls3nbr1m64spbnfw8ppwcpm-uftp-4.9.5-man/share/man/
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/c634bpsh2ls3nbr1m64spbnfw8ppwcpm-uftp-4.9.5-man
/nix/store/a3qh6zml4r233i6a12887w2jh5zr79ci-uftp-4.9.5
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nano: 3.0 -> 3.1
Date: Sun, 07 Oct 2018 03:48:56 +0000
Message-ID: <47991.c427623596@nixpkgs.nixlore.dev>
In-Reply-To: <47991@nixpkgs.nixlore.dev>
References: <47991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47991#issuecomment-427623596
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47991&attempt_id=4d12e1c1-5371-4938-b341-a9ab48acb3ef)

Attempted: nano

Partial log (click to expand)
```
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/private/tmp/nix-build-nano-3.1.drv-0/nano-3.1'
make[1]: Leaving directory '/private/tmp/nix-build-nano-3.1.drv-0/nano-3.1'
post-installation fixup
gzipping man pages under /nix/store/db0sg2f11cczqlhrmflr34kyzlik65p6-nano-3.1/share/man/
strip is /nix/store/9xjkb4xz0b5lmizij9ppxy7lkxdxhx6b-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/db0sg2f11cczqlhrmflr34kyzlik65p6-nano-3.1/bin
patching script interpreter paths in /nix/store/db0sg2f11cczqlhrmflr34kyzlik65p6-nano-3.1
strip is /nix/store/9xjkb4xz0b5lmizij9ppxy7lkxdxhx6b-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/ncqx7l396yy8r787xj1aqfqlrwjn0cv2-nano-3.1-info
```

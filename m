From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boohu: 0.11 -> 0.11.1
Date: Thu, 29 Nov 2018 21:38:30 +0000
Message-ID: <51248.c443002673@nixpkgs.nixlore.dev>
In-Reply-To: <51248@nixpkgs.nixlore.dev>
References: <51248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51248#issuecomment-443002673
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51248&attempt_id=96466a0b-c433-41f7-9533-02428890a905)

Attempted: boohu

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/zd3rnm53w9fa2gxgznrksgciln14jbzp-boohu-0.11.1-bin
shrinking /nix/store/zd3rnm53w9fa2gxgznrksgciln14jbzp-boohu-0.11.1-bin/bin/boohu
cannot find section .dynamic
strip is /nix/store/n4hb93w6j076xcjw5pm09rdmc09s075b-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zd3rnm53w9fa2gxgznrksgciln14jbzp-boohu-0.11.1-bin/bin
patching script interpreter paths in /nix/store/zd3rnm53w9fa2gxgznrksgciln14jbzp-boohu-0.11.1-bin
checking for references to /build in /nix/store/zd3rnm53w9fa2gxgznrksgciln14jbzp-boohu-0.11.1-bin...
cannot find section .dynamic
strip is /nix/store/n4hb93w6j076xcjw5pm09rdmc09s075b-binutils-2.30/bin/strip
/nix/store/zd3rnm53w9fa2gxgznrksgciln14jbzp-boohu-0.11.1-bin
```

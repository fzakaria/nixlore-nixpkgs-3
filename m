From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boohu: 0.10 -> 0.11
Date: Thu, 29 Nov 2018 01:39:42 +0000
Message-ID: <51188.c442673298@nixpkgs.nixlore.dev>
In-Reply-To: <51188@nixpkgs.nixlore.dev>
References: <51188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51188#issuecomment-442673298
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51188&attempt_id=08e0167e-e2bd-40c7-97c9-12e6a5f8d900)

Attempted: boohu

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/6vzgxr6c45s7b18ykhpd5kmjid6b07m5-boohu-0.11.0-bin
shrinking /nix/store/6vzgxr6c45s7b18ykhpd5kmjid6b07m5-boohu-0.11.0-bin/bin/boohu
cannot find section .dynamic
strip is /nix/store/n4hb93w6j076xcjw5pm09rdmc09s075b-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6vzgxr6c45s7b18ykhpd5kmjid6b07m5-boohu-0.11.0-bin/bin
patching script interpreter paths in /nix/store/6vzgxr6c45s7b18ykhpd5kmjid6b07m5-boohu-0.11.0-bin
checking for references to /build in /nix/store/6vzgxr6c45s7b18ykhpd5kmjid6b07m5-boohu-0.11.0-bin...
cannot find section .dynamic
strip is /nix/store/n4hb93w6j076xcjw5pm09rdmc09s075b-binutils-2.30/bin/strip
/nix/store/6vzgxr6c45s7b18ykhpd5kmjid6b07m5-boohu-0.11.0-bin
```

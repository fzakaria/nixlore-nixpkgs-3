From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snapraid: 11.2 -> 11.3
Date: Thu, 08 Nov 2018 20:32:50 +0000
Message-ID: <49938.c437145650@nixpkgs.nixlore.dev>
In-Reply-To: <49938@nixpkgs.nixlore.dev>
References: <49938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49938#issuecomment-437145650
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49938&attempt_id=ef66a0c8-a23d-4f22-be89-5832da612461)

Attempted: snapraid

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/8amm4hf9881g0fkcjzaw94zaicagajba-snapraid-11.3
shrinking /nix/store/8amm4hf9881g0fkcjzaw94zaicagajba-snapraid-11.3/bin/snapraid
gzipping man pages under /nix/store/8amm4hf9881g0fkcjzaw94zaicagajba-snapraid-11.3/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8amm4hf9881g0fkcjzaw94zaicagajba-snapraid-11.3/bin
patching script interpreter paths in /nix/store/8amm4hf9881g0fkcjzaw94zaicagajba-snapraid-11.3
checking for references to /build in /nix/store/8amm4hf9881g0fkcjzaw94zaicagajba-snapraid-11.3...
/nix/store/8amm4hf9881g0fkcjzaw94zaicagajba-snapraid-11.3
```

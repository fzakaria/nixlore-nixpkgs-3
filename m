From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prosody: 0.10.0 -> 0.10.1
Date: Thu, 17 May 2018 09:24:42 +0000
Message-ID: <40645.c389803601@nixpkgs.nixlore.dev>
In-Reply-To: <40645@nixpkgs.nixlore.dev>
References: <40645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40645#issuecomment-389803601
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40645&attempt_id=1b9f172b-ab58-4b3a-b878-5465bb4efb32)

Attempted: prosody

Partial log (click to expand)
```
shrinking /nix/store/fqsx39k320sggafc5wjx73zbplpfrycd-prosody-0.10.1/lib/prosody/util/hashes.so
shrinking /nix/store/fqsx39k320sggafc5wjx73zbplpfrycd-prosody-0.10.1/lib/prosody/util/encodings.so
gzipping man pages under /nix/store/fqsx39k320sggafc5wjx73zbplpfrycd-prosody-0.10.1/share/man/
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fqsx39k320sggafc5wjx73zbplpfrycd-prosody-0.10.1/lib  /nix/store/fqsx39k320sggafc5wjx73zbplpfrycd-prosody-0.10.1/bin
patching script interpreter paths in /nix/store/fqsx39k320sggafc5wjx73zbplpfrycd-prosody-0.10.1
/nix/store/fqsx39k320sggafc5wjx73zbplpfrycd-prosody-0.10.1/bin/.prosodyctl-wrapped: interpreter directive changed from "/usr/bin/env lua" to "/nix/store/7b3722cywrqqwsgf7fzbyhy21qdmd2rh-lua-5.2.3/bin/lua"
/nix/store/fqsx39k320sggafc5wjx73zbplpfrycd-prosody-0.10.1/bin/.prosody-wrapped: interpreter directive changed from "/usr/bin/env lua" to "/nix/store/7b3722cywrqqwsgf7fzbyhy21qdmd2rh-lua-5.2.3/bin/lua"
checking for references to /build in /nix/store/fqsx39k320sggafc5wjx73zbplpfrycd-prosody-0.10.1...
/nix/store/fqsx39k320sggafc5wjx73zbplpfrycd-prosody-0.10.1
```

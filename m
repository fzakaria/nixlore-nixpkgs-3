From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nspr: 4.18 -> 4.19
Date: Sat, 31 Mar 2018 10:55:22 +0000
Message-ID: <38199.c377684597@nixpkgs.nixlore.dev>
In-Reply-To: <38199@nixpkgs.nixlore.dev>
References: <38199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38199#issuecomment-377684597
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38199&attempt_id=2735d366-634b-4d54-b977-48b3a776ae3c)

Attempted: nspr

Partial log (click to expand)
```
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bf93pxykk8gr0cr1jqy42ya2bavqv0bf-nspr-4.19/lib
patching script interpreter paths in /nix/store/bf93pxykk8gr0cr1jqy42ya2bavqv0bf-nspr-4.19
checking for references to /tmp/nix-build-nspr-4.19.drv-0 in /nix/store/bf93pxykk8gr0cr1jqy42ya2bavqv0bf-nspr-4.19...
shrinking RPATHs of ELF executables and libraries in /nix/store/rf1dkqh5s1pnw9z8ydi742c7b5p8x9vi-nspr-4.19-dev
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rf1dkqh5s1pnw9z8ydi742c7b5p8x9vi-nspr-4.19-dev/lib  /nix/store/rf1dkqh5s1pnw9z8ydi742c7b5p8x9vi-nspr-4.19-dev/bin
patching script interpreter paths in /nix/store/rf1dkqh5s1pnw9z8ydi742c7b5p8x9vi-nspr-4.19-dev
/nix/store/rf1dkqh5s1pnw9z8ydi742c7b5p8x9vi-nspr-4.19-dev/bin/nspr-config: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
checking for references to /tmp/nix-build-nspr-4.19.drv-0 in /nix/store/rf1dkqh5s1pnw9z8ydi742c7b5p8x9vi-nspr-4.19-dev...
```

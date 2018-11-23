From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] golint: 20180208 -> 20181026
Date: Fri, 23 Nov 2018 11:05:02 +0000
Message-ID: <50908.c441212829@nixpkgs.nixlore.dev>
In-Reply-To: <50908@nixpkgs.nixlore.dev>
References: <50908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50908#issuecomment-441212829
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50908&attempt_id=c3506094-c184-4c65-af23-a51c70a4e631)

Attempted: golint

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/91a7ddlspg14fw601cwy8vvggmr6a1yz-lint-20181026-c67002c-bin
shrinking /nix/store/91a7ddlspg14fw601cwy8vvggmr6a1yz-lint-20181026-c67002c-bin/bin/golint
cannot find section .dynamic
strip is /nix/store/6dpnd5aniypn8124mmy8f88s4mq2zl07-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/91a7ddlspg14fw601cwy8vvggmr6a1yz-lint-20181026-c67002c-bin/bin
patching script interpreter paths in /nix/store/91a7ddlspg14fw601cwy8vvggmr6a1yz-lint-20181026-c67002c-bin
checking for references to /build in /nix/store/91a7ddlspg14fw601cwy8vvggmr6a1yz-lint-20181026-c67002c-bin...
cannot find section .dynamic
strip is /nix/store/6dpnd5aniypn8124mmy8f88s4mq2zl07-binutils-2.30/bin/strip
/nix/store/91a7ddlspg14fw601cwy8vvggmr6a1yz-lint-20181026-c67002c-bin
```

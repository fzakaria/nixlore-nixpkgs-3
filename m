From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boehmgc: 7.6.8 -> 8.0.0
Date: Tue, 16 Oct 2018 18:02:36 +0000
Message-ID: <48560.c430337814@nixpkgs.nixlore.dev>
In-Reply-To: <48560@nixpkgs.nixlore.dev>
References: <48560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48560#issuecomment-430337814
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48560&attempt_id=4ec8ffa8-225f-4836-bd23-b1f415fa58c5)

Attempted: pkgsCross.armv7l-hf-multiplatform.nix

Partial log (click to expand)
```
gzipping man pages under /nix/store/zfcj10cp2r21w3ra2fsyxichib6bwlkj-nix-2.1.3-armv7l-unknown-linux-gnueabihf-man/share/man/
patching script interpreter paths in /nix/store/zfcj10cp2r21w3ra2fsyxichib6bwlkj-nix-2.1.3-armv7l-unknown-linux-gnueabihf-man
checking for references to /build in /nix/store/zfcj10cp2r21w3ra2fsyxichib6bwlkj-nix-2.1.3-armv7l-unknown-linux-gnueabihf-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/dclxicz7yb9zyf4k6c9xgagijf2h4nql-nix-2.1.3-armv7l-unknown-linux-gnueabihf-doc
patching script interpreter paths in /nix/store/dclxicz7yb9zyf4k6c9xgagijf2h4nql-nix-2.1.3-armv7l-unknown-linux-gnueabihf-doc
checking for references to /build in /nix/store/dclxicz7yb9zyf4k6c9xgagijf2h4nql-nix-2.1.3-armv7l-unknown-linux-gnueabihf-doc...
shrinking RPATHs of ELF executables and libraries in /nix/store/1149r08v3mi268kks89r2h69blsvkn9d-nix-2.1.3-armv7l-unknown-linux-gnueabihf-debug
patching script interpreter paths in /nix/store/1149r08v3mi268kks89r2h69blsvkn9d-nix-2.1.3-armv7l-unknown-linux-gnueabihf-debug
checking for references to /build in /nix/store/1149r08v3mi268kks89r2h69blsvkn9d-nix-2.1.3-armv7l-unknown-linux-gnueabihf-debug...
/nix/store/0xzydrky1bfghdbhif363qwwglb9xxlb-nix-2.1.3-armv7l-unknown-linux-gnueabihf
```

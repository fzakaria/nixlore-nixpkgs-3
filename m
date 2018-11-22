From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgcenter: init at 0.5.0
Date: Thu, 22 Nov 2018 08:22:43 +0000
Message-ID: <49267.c440949196@nixpkgs.nixlore.dev>
In-Reply-To: <49267@nixpkgs.nixlore.dev>
References: <49267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49267#issuecomment-440949196
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49267&attempt_id=7de9cfef-2865-4a92-bc4b-66d497fe2df8)

Attempted: pgcenter

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/bliwiqsmppkmbmlzaq79qmlc33pd5dwk-pgcenter-0.5.0-bin
shrinking /nix/store/bliwiqsmppkmbmlzaq79qmlc33pd5dwk-pgcenter-0.5.0-bin/bin/pgcenter-ef671b5
shrinking /nix/store/bliwiqsmppkmbmlzaq79qmlc33pd5dwk-pgcenter-0.5.0-bin/bin/pgcenter
strip is /nix/store/rpbg8gmqxhz8g61p1plz5d2srs84pvmv-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bliwiqsmppkmbmlzaq79qmlc33pd5dwk-pgcenter-0.5.0-bin/bin
patching script interpreter paths in /nix/store/bliwiqsmppkmbmlzaq79qmlc33pd5dwk-pgcenter-0.5.0-bin
checking for references to /build in /nix/store/bliwiqsmppkmbmlzaq79qmlc33pd5dwk-pgcenter-0.5.0-bin...
strip is /nix/store/rpbg8gmqxhz8g61p1plz5d2srs84pvmv-binutils-2.30/bin/strip
/nix/store/bliwiqsmppkmbmlzaq79qmlc33pd5dwk-pgcenter-0.5.0-bin
```

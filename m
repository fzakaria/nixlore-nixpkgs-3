From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logrotate: 3.13.0 -> 3.14.0
Date: Thu, 15 Mar 2018 03:50:26 +0000
Message-ID: <37061.c373252283@nixpkgs.nixlore.dev>
In-Reply-To: <37061@nixpkgs.nixlore.dev>
References: <37061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37061#issuecomment-373252283
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37061&attempt_id=2ba13b4a-a13f-4f31-8e6f-22277c96dbcf)

Attempted: logrotate

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/q75iwskpkg24mmd3pz1mibbrmjwiccjn-logrotate-3.14.0
shrinking /nix/store/q75iwskpkg24mmd3pz1mibbrmjwiccjn-logrotate-3.14.0/sbin/logrotate
gzipping man pages under /nix/store/q75iwskpkg24mmd3pz1mibbrmjwiccjn-logrotate-3.14.0/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/q75iwskpkg24mmd3pz1mibbrmjwiccjn-logrotate-3.14.0/sbin
patching script interpreter paths in /nix/store/q75iwskpkg24mmd3pz1mibbrmjwiccjn-logrotate-3.14.0
checking for references to /build in /nix/store/q75iwskpkg24mmd3pz1mibbrmjwiccjn-logrotate-3.14.0...
moving /nix/store/q75iwskpkg24mmd3pz1mibbrmjwiccjn-logrotate-3.14.0/sbin/* to /nix/store/q75iwskpkg24mmd3pz1mibbrmjwiccjn-logrotate-3.14.0/bin
/nix/store/q75iwskpkg24mmd3pz1mibbrmjwiccjn-logrotate-3.14.0
```

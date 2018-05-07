From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fwup: 1.0.0 -> 1.1.0
Date: Mon, 07 May 2018 11:39:07 +0000
Message-ID: <40110.c387038511@nixpkgs.nixlore.dev>
In-Reply-To: <40110@nixpkgs.nixlore.dev>
References: <40110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40110#issuecomment-387038511
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40110&attempt_id=4c4904bf-2a34-4e08-8724-09f7a2cbdf66)

Attempted: fwup

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/dbq71zp00nxk55gs43x3xbaakjkgp4z0-fwup-1.1.0
shrinking /nix/store/dbq71zp00nxk55gs43x3xbaakjkgp4z0-fwup-1.1.0/bin/fwup
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dbq71zp00nxk55gs43x3xbaakjkgp4z0-fwup-1.1.0/bin
patching script interpreter paths in /nix/store/dbq71zp00nxk55gs43x3xbaakjkgp4z0-fwup-1.1.0
/nix/store/dbq71zp00nxk55gs43x3xbaakjkgp4z0-fwup-1.1.0/bin/img2fwup: interpreter directive changed from "/bin/bash" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/dbq71zp00nxk55gs43x3xbaakjkgp4z0-fwup-1.1.0...
/nix/store/dbq71zp00nxk55gs43x3xbaakjkgp4z0-fwup-1.1.0
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cointop: init at 2018-05-03
Date: Thu, 03 May 2018 13:16:18 +0000
Message-ID: <39920.c386291699@nixpkgs.nixlore.dev>
In-Reply-To: <39920@nixpkgs.nixlore.dev>
References: <39920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39920#issuecomment-386291699
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39920&attempt_id=5880be24-a225-44db-9588-bd64d22f74c1)

Attempted: cointop

Partial log (click to expand)
```
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/3p9ghhsglcidz85hdzs89aqjvgjgnfrj-cointop-unstable-2018-05-03
/nix/store/3p9ghhsglcidz85hdzs89aqjvgjgnfrj-cointop-unstable-2018-05-03/share/go/src/github.com/miguelmota/cointop/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/3p9ghhsglcidz85hdzs89aqjvgjgnfrj-cointop-unstable-2018-05-03/share/go/src/github.com/miguelmota/cointop/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/3p9ghhsglcidz85hdzs89aqjvgjgnfrj-cointop-unstable-2018-05-03/share/go/src/github.com/miguelmota/cointop/vendor/golang.org/x/sys/plan9/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/3p9ghhsglcidz85hdzs89aqjvgjgnfrj-cointop-unstable-2018-05-03/share/go/src/github.com/miguelmota/cointop/vendor/golang.org/x/sys/plan9/mksysnum_plan9.sh: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/3p9ghhsglcidz85hdzs89aqjvgjgnfrj-cointop-unstable-2018-05-03/share/go/src/github.com/miguelmota/cointop/vendor/golang.org/x/sys/plan9/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/3p9ghhsglcidz85hdzs89aqjvgjgnfrj-cointop-unstable-2018-05-03/share/go/src/github.com/miguelmota/cointop/install.sh: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/3p9ghhsglcidz85hdzs89aqjvgjgnfrj-cointop-unstable-2018-05-03...
/nix/store/gc005z90lvs8fd4rssk7r6gqlr2q3c4y-cointop-unstable-2018-05-03-bin
```

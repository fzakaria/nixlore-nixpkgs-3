From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cointop: init at 2018-05-03
Date: Thu, 03 May 2018 13:35:35 +0000
Message-ID: <39920.c386297496@nixpkgs.nixlore.dev>
In-Reply-To: <39920@nixpkgs.nixlore.dev>
References: <39920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39920#issuecomment-386297496
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39920&attempt_id=f7b43b36-e4b3-4a96-800f-054482b56cbf)

Attempted: cointop

Partial log (click to expand)
```
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/8rd1dbvcnwddz38l9kp30x5qmaj6wjhv-cointop-unstable-2018-05-03
/nix/store/8rd1dbvcnwddz38l9kp30x5qmaj6wjhv-cointop-unstable-2018-05-03/share/go/src/github.com/miguelmota/cointop/install.sh: interpreter directive changed from "/bin/bash" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/bash"
/nix/store/8rd1dbvcnwddz38l9kp30x5qmaj6wjhv-cointop-unstable-2018-05-03/share/go/src/github.com/miguelmota/cointop/vendor/golang.org/x/sys/plan9/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/bash"
/nix/store/8rd1dbvcnwddz38l9kp30x5qmaj6wjhv-cointop-unstable-2018-05-03/share/go/src/github.com/miguelmota/cointop/vendor/golang.org/x/sys/plan9/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/bash"
/nix/store/8rd1dbvcnwddz38l9kp30x5qmaj6wjhv-cointop-unstable-2018-05-03/share/go/src/github.com/miguelmota/cointop/vendor/golang.org/x/sys/plan9/mksysnum_plan9.sh: interpreter directive changed from "/bin/sh" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/sh"
/nix/store/8rd1dbvcnwddz38l9kp30x5qmaj6wjhv-cointop-unstable-2018-05-03/share/go/src/github.com/miguelmota/cointop/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/bash"
/nix/store/8rd1dbvcnwddz38l9kp30x5qmaj6wjhv-cointop-unstable-2018-05-03/share/go/src/github.com/miguelmota/cointop/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/8rd1dbvcnwddz38l9kp30x5qmaj6wjhv-cointop-unstable-2018-05-03...
/nix/store/3q0zh1x9fy1m8mg4rhcy16zixv1fpshj-cointop-unstable-2018-05-03-bin
```

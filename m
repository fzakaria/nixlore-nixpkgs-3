From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dydisnix: init at unstable
Date: Wed, 31 Oct 2018 07:09:19 +0000
Message-ID: <49366.c434583607@nixpkgs.nixlore.dev>
In-Reply-To: <49366@nixpkgs.nixlore.dev>
References: <49366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49366#issuecomment-434583607
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49366&attempt_id=441947d2-f521-4948-bc9b-cfe98e4c2089)

Attempted: dydisnix

Partial log (click to expand)
```
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/02yrygxmv9m0cnb7z2q6xkzgy4d9ywzr-dydisnix-unstable-2018-04-26/lib  /nix/store/02yrygxmv9m0cnb7z2q6xkzgy4d9ywzr-dydisnix-unstable-2018-04-26/bin
patching script interpreter paths in /nix/store/02yrygxmv9m0cnb7z2q6xkzgy4d9ywzr-dydisnix-unstable-2018-04-26
/nix/store/02yrygxmv9m0cnb7z2q6xkzgy4d9ywzr-dydisnix-unstable-2018-04-26/bin/dydisnix-xml: interpreter directive changed from "/bin/bash -e" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/bash -e"
/nix/store/02yrygxmv9m0cnb7z2q6xkzgy4d9ywzr-dydisnix-unstable-2018-04-26/bin/dydisnix-augment-infra: interpreter directive changed from "/bin/bash -e" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/bash -e"
/nix/store/02yrygxmv9m0cnb7z2q6xkzgy4d9ywzr-dydisnix-unstable-2018-04-26/bin/dydisnix-self-adapt: interpreter directive changed from "/bin/bash -e" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/bash -e"
/nix/store/02yrygxmv9m0cnb7z2q6xkzgy4d9ywzr-dydisnix-unstable-2018-04-26/bin/dydisnix-env: interpreter directive changed from "/bin/bash -e" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/bash -e"
/nix/store/02yrygxmv9m0cnb7z2q6xkzgy4d9ywzr-dydisnix-unstable-2018-04-26/bin/dydisnix-gendist: interpreter directive changed from "/bin/bash -e" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/bash -e"
checking for references to /build in /nix/store/02yrygxmv9m0cnb7z2q6xkzgy4d9ywzr-dydisnix-unstable-2018-04-26...
/nix/store/02yrygxmv9m0cnb7z2q6xkzgy4d9ywzr-dydisnix-unstable-2018-04-26
```

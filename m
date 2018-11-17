From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pakcs: 2.0.2-b9 -> 2.0.2
Date: Sat, 17 Nov 2018 10:13:44 +0000
Message-ID: <50487.c439605716@nixpkgs.nixlore.dev>
In-Reply-To: <50487@nixpkgs.nixlore.dev>
References: <50487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50487#issuecomment-439605716
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50487&attempt_id=a51e677f-69ee-45b4-8622-42f7e3d5a81f)

Attempted: pakcs

Partial log (click to expand)
```
/nix/store/s883c0rbkkqkljk0rzwksrgj1981g3zq-pakcs-2.0.2/pakcs/scripts/cleancurry.sh: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/s883c0rbkkqkljk0rzwksrgj1981g3zq-pakcs-2.0.2/pakcs/scripts/configure-pakcs: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/s883c0rbkkqkljk0rzwksrgj1981g3zq-pakcs-2.0.2/pakcs/scripts/pakcs.sh: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/s883c0rbkkqkljk0rzwksrgj1981g3zq-pakcs-2.0.2/pakcs/scripts/pakcs-makesavedstate.sh: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/s883c0rbkkqkljk0rzwksrgj1981g3zq-pakcs-2.0.2/pakcs/testsuite/test.sh: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/s883c0rbkkqkljk0rzwksrgj1981g3zq-pakcs-2.0.2/pakcs/tools/Peval/peval: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/s883c0rbkkqkljk0rzwksrgj1981g3zq-pakcs-2.0.2/pakcs/frontend/curry-frontend/debian/rules: interpreter directive changed from "/usr/bin/make -f" to "/nix/store/fabhw7nzi5ij0ff3dljxnfnldgzrcqgv-gnumake-4.2.1/bin/make -f"
/nix/store/s883c0rbkkqkljk0rzwksrgj1981g3zq-pakcs-2.0.2/pakcs/frontend/curry-base/debian/rules: interpreter directive changed from "/usr/bin/make -f" to "/nix/store/fabhw7nzi5ij0ff3dljxnfnldgzrcqgv-gnumake-4.2.1/bin/make -f"
checking for references to /build in /nix/store/s883c0rbkkqkljk0rzwksrgj1981g3zq-pakcs-2.0.2...
/nix/store/s883c0rbkkqkljk0rzwksrgj1981g3zq-pakcs-2.0.2
```

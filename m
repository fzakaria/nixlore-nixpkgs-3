From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dydisnix: init at unstable
Date: Sun, 28 Oct 2018 21:49:03 +0000
Message-ID: <49366.c433744656@nixpkgs.nixlore.dev>
In-Reply-To: <49366@nixpkgs.nixlore.dev>
References: <49366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49366#issuecomment-433744656
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49366&attempt_id=7096798f-0524-419f-a476-bcab290ab88e)

Attempted: dydisnix

Partial log (click to expand)
```
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2fy72qs2x7pn0zwhp77gc8bdb1pvfgad-dydisnix-0.0/lib  /nix/store/2fy72qs2x7pn0zwhp77gc8bdb1pvfgad-dydisnix-0.0/bin
patching script interpreter paths in /nix/store/2fy72qs2x7pn0zwhp77gc8bdb1pvfgad-dydisnix-0.0
/nix/store/2fy72qs2x7pn0zwhp77gc8bdb1pvfgad-dydisnix-0.0/bin/dydisnix-xml: interpreter directive changed from "/bin/bash -e" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/bash -e"
/nix/store/2fy72qs2x7pn0zwhp77gc8bdb1pvfgad-dydisnix-0.0/bin/dydisnix-augment-infra: interpreter directive changed from "/bin/bash -e" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/bash -e"
/nix/store/2fy72qs2x7pn0zwhp77gc8bdb1pvfgad-dydisnix-0.0/bin/dydisnix-self-adapt: interpreter directive changed from "/bin/bash -e" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/bash -e"
/nix/store/2fy72qs2x7pn0zwhp77gc8bdb1pvfgad-dydisnix-0.0/bin/dydisnix-env: interpreter directive changed from "/bin/bash -e" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/bash -e"
/nix/store/2fy72qs2x7pn0zwhp77gc8bdb1pvfgad-dydisnix-0.0/bin/dydisnix-gendist: interpreter directive changed from "/bin/bash -e" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/bash -e"
checking for references to /build in /nix/store/2fy72qs2x7pn0zwhp77gc8bdb1pvfgad-dydisnix-0.0...
/nix/store/2fy72qs2x7pn0zwhp77gc8bdb1pvfgad-dydisnix-0.0
```

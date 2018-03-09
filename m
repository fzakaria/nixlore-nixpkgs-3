From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] singularity: 2.4 -> 2.4.2
Date: Fri, 09 Mar 2018 20:33:19 +0000
Message-ID: <36691.c371937501@nixpkgs.nixlore.dev>
In-Reply-To: <36691@nixpkgs.nixlore.dev>
References: <36691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36691#issuecomment-371937501
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36691&attempt_id=455707c6-698b-48c1-9518-cf8a3f6e2bee)

Partial log (click to expand)
```
/nix/store/64n6qi39xvh6jvi7qzpkfxpq1d57xw45-singularity-2.4.2/libexec/singularity/cli/instance.stop.exec: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/64n6qi39xvh6jvi7qzpkfxpq1d57xw45-singularity-2.4.2/libexec/singularity/cli/image.expand.exec: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/64n6qi39xvh6jvi7qzpkfxpq1d57xw45-singularity-2.4.2/libexec/singularity/cli/help.exec: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/64n6qi39xvh6jvi7qzpkfxpq1d57xw45-singularity-2.4.2/libexec/singularity/cli/check.exec: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/64n6qi39xvh6jvi7qzpkfxpq1d57xw45-singularity-2.4.2/libexec/singularity/helpers/check.sh: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/64n6qi39xvh6jvi7qzpkfxpq1d57xw45-singularity-2.4.2/libexec/singularity/helpers/help.sh: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/64n6qi39xvh6jvi7qzpkfxpq1d57xw45-singularity-2.4.2/libexec/singularity/helpers/inspect.sh: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/64n6qi39xvh6jvi7qzpkfxpq1d57xw45-singularity-2.4.2/libexec/singularity/helpers/image.sh: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/64n6qi39xvh6jvi7qzpkfxpq1d57xw45-singularity-2.4.2/libexec/singularity/helpers/apps/list.sh: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/64n6qi39xvh6jvi7qzpkfxpq1d57xw45-singularity-2.4.2
```

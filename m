From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scanbd: 1.4.4 -> 1.5.1
Date: Wed, 28 Feb 2018 04:07:42 +0000
Message-ID: <36013.c369115134@nixpkgs.nixlore.dev>
In-Reply-To: <36013@nixpkgs.nixlore.dev>
References: <36013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36013#issuecomment-369115134
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36013&attempt_id=5a38e24b-4f71-48ed-b9bc-bf7dcdee70dd)

Partial log (click to expand)
```
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/liydcxfgnz54imzgmgkzbc2g6k0awxkm-scanbd-1.5.1/sbin 
patching script interpreter paths in /nix/store/liydcxfgnz54imzgmgkzbc2g6k0awxkm-scanbd-1.5.1
/nix/store/liydcxfgnz54imzgmgkzbc2g6k0awxkm-scanbd-1.5.1/etc/scanbd/test.script: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/liydcxfgnz54imzgmgkzbc2g6k0awxkm-scanbd-1.5.1/etc/scanbd/example.script: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/liydcxfgnz54imzgmgkzbc2g6k0awxkm-scanbd-1.5.1/etc/scanbd/scanadf.script: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/liydcxfgnz54imzgmgkzbc2g6k0awxkm-scanbd-1.5.1/etc/scanbd/insert.script: interpreter directive changed from " /bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/liydcxfgnz54imzgmgkzbc2g6k0awxkm-scanbd-1.5.1/etc/scanbd/action.script: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
checking for references to /tmp/nix-build-scanbd-1.5.1.drv-0 in /nix/store/liydcxfgnz54imzgmgkzbc2g6k0awxkm-scanbd-1.5.1...
moving /nix/store/liydcxfgnz54imzgmgkzbc2g6k0awxkm-scanbd-1.5.1/sbin/* to /nix/store/liydcxfgnz54imzgmgkzbc2g6k0awxkm-scanbd-1.5.1/bin
```

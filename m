From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] preview: add Shenandoah GC to openjdk packages by default
Date: Fri, 30 Mar 2018 03:33:39 +0000
Message-ID: <37722.c377436331@nixpkgs.nixlore.dev>
In-Reply-To: <37722@nixpkgs.nixlore.dev>
References: <37722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37722#issuecomment-377436331
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37722&attempt_id=0c1d92e6-1708-43ba-b8e4-c4e9d59d987a)

Attempted: diffoscope

The following builds were skipped because they don't evaluate on aarch64-linux: openjdk, openjdk10, openjdk8

Partial log (click to expand)
```
Cannot nix-instantiate `openjdk8' because:
[31;1merror:[0m while evaluating the attribute 'buildInputs' of the derivation 'openjdk-8u172b02' at [1m/var/lib/gc-of-borg/nix-test-rs-6/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-6/pkgs/stdenv/generic/make-derivation.nix[0m:148:11:
while evaluating the attribute 'buildCommand' of the derivation 'openjdk-bootstrap' at [1m/var/lib/gc-of-borg/nix-test-rs-6/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-6/pkgs/stdenv/generic/make-derivation.nix[0m:148:11:
No bootstrap for system

these derivations will be built:
  /nix/store/hba2ya5bfzn4qjlmxjn2jaajgr15p9fv-rpm-4.14.1.drv
  /nix/store/89sj69z9n6a7cmfdspsj7y3b695pfclz-diffoscope-91.drv
waiting for locks or build slots...
/nix/store/2yrjbjzmm4hhj5l2rxvb8b32dfdl5kyj-diffoscope-91
```

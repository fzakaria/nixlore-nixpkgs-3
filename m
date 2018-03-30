From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Remove Java 7 and Java 9, bootstrap JDK 10 via JDK 10
Date: Fri, 30 Mar 2018 16:13:29 +0000
Message-ID: <38097.c377559895@nixpkgs.nixlore.dev>
In-Reply-To: <38097@nixpkgs.nixlore.dev>
References: <38097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38097#issuecomment-377559895
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38097&attempt_id=94c34079-b822-4600-907c-dec834e68cfe)

The following builds were skipped because they don't evaluate on aarch64-linux: openjdk8

Partial log (click to expand)
```
Cannot nix-instantiate `openjdk8' because:
[31;1merror:[0m while evaluating the attribute 'buildInputs' of the derivation 'openjdk-8u172b02' at [1m/var/lib/gc-of-borg/nix-test-rs-19/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-19/pkgs/stdenv/generic/make-derivation.nix[0m:148:11:
while evaluating the attribute 'buildCommand' of the derivation 'openjdk-bootstrap' at [1m/var/lib/gc-of-borg/nix-test-rs-19/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-19/pkgs/stdenv/generic/make-derivation.nix[0m:148:11:
No bootstrap for system

```

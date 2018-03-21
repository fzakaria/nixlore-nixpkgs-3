From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] (17.09) browserpass: 2.0.11 -> 2.0.13
Date: Wed, 21 Mar 2018 15:48:30 +0000
Message-ID: <37503.c374987622@nixpkgs.nixlore.dev>
In-Reply-To: <37503@nixpkgs.nixlore.dev>
References: <37503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37503#issuecomment-374987622
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37503&attempt_id=bbf31203-4f12-4e87-a4f7-f7cc83de3924)

The following builds were skipped because they don't evaluate on aarch64-linux: browserpass

Partial log (click to expand)
```
Cannot nix-instantiate `browserpass' because:
[31;1merror:[0m while evaluating the attribute 'buildInputs' of the derivation 'browserpass-2.0.13' at [1m/var/lib/gc-of-borg/nix-test-rs-4/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-4/pkgs/stdenv/generic/make-derivation.nix[0m:98:11:
while evaluating the attribute 'GOARCH' of the derivation 'go-1.9.2' at [1m/var/lib/gc-of-borg/nix-test-rs-4/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-4/pkgs/stdenv/generic/make-derivation.nix[0m:98:11:
Unsupported system

```

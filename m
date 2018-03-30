From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hugo: 0.32.2 -> 0.36.1
Date: Fri, 30 Mar 2018 17:19:33 +0000
Message-ID: <38131.c377574701@nixpkgs.nixlore.dev>
In-Reply-To: <38131@nixpkgs.nixlore.dev>
References: <38131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38131#issuecomment-377574701
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38131&attempt_id=da1124d7-f1c8-4cc1-a2ee-99e80d474f21)

The following builds were skipped because they don't evaluate on aarch64-linux: hugo

Partial log (click to expand)
```
Cannot nix-instantiate `hugo' because:
[31;1merror:[0m while evaluating the attribute 'buildInputs' of the derivation 'hugo-0.36.1' at [1m/var/lib/gc-of-borg/nix-test-rs-23/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-23/pkgs/stdenv/generic/make-derivation.nix[0m:98:11:
while evaluating the attribute 'GOARCH' of the derivation 'go-1.9.2' at [1m/var/lib/gc-of-borg/nix-test-rs-23/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-23/pkgs/stdenv/generic/make-derivation.nix[0m:98:11:
Unsupported system

```

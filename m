From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtensorflow: 1.9.0 -> 1.10.1
Date: Thu, 20 Sep 2018 18:14:47 +0000
Message-ID: <47025.c423281999@nixpkgs.nixlore.dev>
In-Reply-To: <47025@nixpkgs.nixlore.dev>
References: <47025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47025#issuecomment-423281999
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47025&attempt_id=3fbef6ba-d676-4b27-8599-557ff13740c3)

The following builds were skipped because they don't evaluate on aarch64-linux: libtensorflow

Partial log (click to expand)
```
Cannot nix-instantiate `libtensorflow' because:
error: while evaluating the attribute 'src' of the derivation 'libtensorflow-1.10.1' at /var/lib/gc-of-borg/nix-test-rs-6/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-6/pkgs/stdenv/generic/make-derivation.nix:177:11:
while evaluating the derivation attribute 'name' at /var/lib/gc-of-borg/nix-test-rs-6/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-6/pkgs/stdenv/generic/make-derivation.nix:177:11:
libtensorflow is not available for this platform!

```

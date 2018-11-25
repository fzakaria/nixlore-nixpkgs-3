From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deskew: init at 1.25
Date: Sun, 25 Nov 2018 15:52:53 +0000
Message-ID: <51011.c441450479@nixpkgs.nixlore.dev>
In-Reply-To: <51011@nixpkgs.nixlore.dev>
References: <51011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51011#issuecomment-441450479
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51011&attempt_id=9af84632-bc92-4f04-a256-25f13bff51af)

The following builds were skipped because they don't evaluate on aarch64-linux: deskew

Partial log (click to expand)
```
Cannot nix-instantiate `deskew' because:
error: while evaluating the attribute 'nativeBuildInputs' of the derivation 'deskew-1.25' at /var/lib/gc-of-borg/nix-test-rs-31/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-31/pkgs/stdenv/generic/make-derivation.nix:180:11:
while evaluating the attribute 'buildInputs' of the derivation 'fpc-3.0.0' at /var/lib/gc-of-borg/nix-test-rs-31/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-31/pkgs/stdenv/generic/make-derivation.nix:180:11:
while evaluating the attribute 'src' of the derivation 'fpc-2.6.0-binary' at /var/lib/gc-of-borg/nix-test-rs-31/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-31/pkgs/stdenv/generic/make-derivation.nix:180:11:
Not supported on aarch64-linux.

```

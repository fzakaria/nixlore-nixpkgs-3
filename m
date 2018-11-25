From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deskew: init at 1.25
Date: Sun, 25 Nov 2018 04:40:14 +0000
Message-ID: <51011.c441414901@nixpkgs.nixlore.dev>
In-Reply-To: <51011@nixpkgs.nixlore.dev>
References: <51011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51011#issuecomment-441414901
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51011&attempt_id=c24e9e26-6885-421e-82e5-65244e1955fa)

The following builds were skipped because they don't evaluate on aarch64-linux: deskew

Partial log (click to expand)
```
Cannot nix-instantiate `deskew' because:
error: while evaluating the attribute 'nativeBuildInputs' of the derivation 'deskew-1.25' at /var/lib/gc-of-borg/nix-test-rs-22/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-22/pkgs/stdenv/generic/make-derivation.nix:180:11:
while evaluating the attribute 'buildInputs' of the derivation 'fpc-3.0.0' at /var/lib/gc-of-borg/nix-test-rs-22/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-22/pkgs/stdenv/generic/make-derivation.nix:180:11:
while evaluating the attribute 'src' of the derivation 'fpc-2.6.0-binary' at /var/lib/gc-of-borg/nix-test-rs-22/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-22/pkgs/stdenv/generic/make-derivation.nix:180:11:
Not supported on aarch64-linux.

```

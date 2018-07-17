From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: 5.2.12 -> 5.2.14
Date: Tue, 17 Jul 2018 15:28:54 +0000
Message-ID: <43659.c405624178@nixpkgs.nixlore.dev>
In-Reply-To: <43659@nixpkgs.nixlore.dev>
References: <43659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43659#issuecomment-405624178
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43659&attempt_id=bd2fb70a-4c9e-40f5-9995-663ecc980554)

The following builds were skipped because they don't evaluate on aarch64-linux: linuxPackages.virtualboxGuestAdditions, linuxPackages_latest.virtualboxGuestAdditions

Partial log (click to expand)
```
Cannot nix-instantiate `linuxPackages.virtualboxGuestAdditions' because:
error: while evaluating the attribute 'buildCommand' of the derivation 'VirtualBox-GuestAdditions-5.2.14-4.14.56' at /var/lib/gc-of-borg/nix-test-rs-4/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-4/pkgs/stdenv/generic/make-derivation.nix:175:11:
Architecture: aarch64-linux not supported for VirtualBox guest additions

Cannot nix-instantiate `linuxPackages_latest.virtualboxGuestAdditions' because:
error: while evaluating the attribute 'buildCommand' of the derivation 'VirtualBox-GuestAdditions-5.2.14-4.17.7' at /var/lib/gc-of-borg/nix-test-rs-4/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-4/pkgs/stdenv/generic/make-derivation.nix:175:11:
Architecture: aarch64-linux not supported for VirtualBox guest additions

```

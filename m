From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wordgrinder: Fix darwin build
Date: Sat, 10 Feb 2018 13:15:24 +0000
Message-ID: <33512.c364652330@nixpkgs.nixlore.dev>
In-Reply-To: <33512@nixpkgs.nixlore.dev>
References: <33512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33512#issuecomment-364652330
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.33512&attempt_id=613a42ea-ce29-4af5-b40f-c7ddcc2567aa)

Partial log (click to expand)
```
error: while evaluating the attribute 'postInstall' of the derivation 'wordgrinder-0.7.1' at /var/lib/gc-of-borg/nix-test-rs-1/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-1/pkgs/stdenv/generic/make-derivation.nix:148:11:
value is a string with context while a list was expected, at /var/lib/gc-of-borg/nix-test-rs-1/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-1/pkgs/applications/office/wordgrinder/default.nix:42:17
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnirehtet: 2.2.1 -> 2.3
Date: Sun, 16 Sep 2018 17:14:33 +0000
Message-ID: <46735.c421798317@nixpkgs.nixlore.dev>
In-Reply-To: <46735@nixpkgs.nixlore.dev>
References: <46735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46735#issuecomment-421798317
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46735&attempt_id=d8f0fed5-952d-4816-83a2-05095b9934c0)

The following builds were skipped because they don't evaluate on aarch64-linux: gnirehtet

Partial log (click to expand)
```
Cannot nix-instantiate `gnirehtet' because:
error: while evaluating the attribute 'patches' of the derivation 'gnirehtet-2.3' at /var/lib/gc-of-borg/nix-test-rs-14/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-14/pkgs/stdenv/generic/make-derivation.nix:179:11:
while evaluating the attribute 'adb' of the derivation 'paths.patch' at /var/lib/gc-of-borg/nix-test-rs-14/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-14/pkgs/stdenv/generic/make-derivation.nix:179:11:
while evaluating the attribute 'src' of the derivation 'android-platform-tools-r26.0.2' at /var/lib/gc-of-borg/nix-test-rs-14/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-14/pkgs/stdenv/generic/make-derivation.nix:179:11:
System aarch64-linux not supported!

```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dhcpcd: add extraFlags option
Date: Thu, 15 Nov 2018 15:51:22 +0000
Message-ID: <49885.c439088140@nixpkgs.nixlore.dev>
In-Reply-To: <49885@nixpkgs.nixlore.dev>
References: <49885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49885#issuecomment-439088140
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49885&attempt_id=d1a10801-db7f-42ff-8bc5-0adea461b8c9)

The following builds were skipped because they don't evaluate on aarch64-linux: tests.networking.scripted.dhcpSimple

Partial log (click to expand)
```
Cannot nix-instantiate `tests.networking.scripted.dhcpSimple' because:
error: while evaluating anonymous function at /var/lib/gc-of-borg/nix-test-rs-5/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-5/lib/attrsets.nix:386:24, called from /var/lib/gc-of-borg/nix-test-rs-5/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-5/lib/attrsets.nix:335:15:
while evaluating 'handleTest' at /var/lib/gc-of-borg/nix-test-rs-5/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-5/nixos/tests/all-tests.nix:17:22, called from /var/lib/gc-of-borg/nix-test-rs-5/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-5/nixos/tests/all-tests.nix:142:25:
while evaluating 'discoverTests' at /var/lib/gc-of-borg/nix-test-rs-5/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-5/nixos/tests/all-tests.nix:13:19, called from /var/lib/gc-of-borg/nix-test-rs-5/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-5/nixos/tests/all-tests.nix:18:5:
access to path '/nix/store/hw9vj1ynh3lfhav6s61gz6vx00gbqmli-grahamc-aarch64-community-5' is forbidden in restricted mode

```

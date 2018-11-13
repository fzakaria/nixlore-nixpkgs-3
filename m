From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dhcpcd: add extraFlags option
Date: Tue, 13 Nov 2018 23:50:50 +0000
Message-ID: <49885.c438483123@nixpkgs.nixlore.dev>
In-Reply-To: <49885@nixpkgs.nixlore.dev>
References: <49885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49885#issuecomment-438483123
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49885&attempt_id=36075cb7-7cc4-4f64-85d9-a75740569ebd)

The following builds were skipped because they don't evaluate on aarch64-linux: tests.networking.scripted.dhcpSimple

Partial log (click to expand)
```
Cannot nix-instantiate `tests.networking.scripted.dhcpSimple' because:
error: while evaluating anonymous function at /var/lib/gc-of-borg/nix-test-rs-23/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-23/lib/attrsets.nix:386:24, called from /var/lib/gc-of-borg/nix-test-rs-23/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-23/lib/attrsets.nix:335:15:
while evaluating 'handleTest' at /var/lib/gc-of-borg/nix-test-rs-23/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-23/nixos/tests/all-tests.nix:17:22, called from /var/lib/gc-of-borg/nix-test-rs-23/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-23/nixos/tests/all-tests.nix:142:25:
while evaluating 'discoverTests' at /var/lib/gc-of-borg/nix-test-rs-23/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-23/nixos/tests/all-tests.nix:13:19, called from /var/lib/gc-of-borg/nix-test-rs-23/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-23/nixos/tests/all-tests.nix:18:5:
access to path '/nix/store/chlcl98b2ardsq30kmqqb7dqj4dm76cj-grahamc-aarch64-community-23' is forbidden in restricted mode

```

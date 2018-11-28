From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/roundcube: add roundcube module
Date: Wed, 28 Nov 2018 17:58:50 +0000
Message-ID: <48049.c442544213@nixpkgs.nixlore.dev>
In-Reply-To: <48049@nixpkgs.nixlore.dev>
References: <48049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48049#issuecomment-442544213
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48049&attempt_id=1637626a-7f6f-44f4-9f4a-d31e9e012fb2)

The following builds were skipped because they don't evaluate on aarch64-linux: tests.roundcube

Partial log (click to expand)
```
Cannot nix-instantiate `tests.roundcube' because:
error: while evaluating 'recursiveUpdate' at /var/lib/gc-of-borg/nix-test-rs-18/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-18/lib/attrsets.nix:415:26, called from /var/lib/gc-of-borg/nix-test-rs-18/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-18/lib/attrsets.nix:148:28:
while evaluating 'recursiveUpdateUntil' at /var/lib/gc-of-borg/nix-test-rs-18/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-18/lib/attrsets.nix:384:37, called from /var/lib/gc-of-borg/nix-test-rs-18/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-18/lib/attrsets.nix:416:5:
while evaluating 'zipAttrsWith' at /var/lib/gc-of-borg/nix-test-rs-18/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-18/lib/attrsets.nix:347:21, called from /var/lib/gc-of-borg/nix-test-rs-18/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-18/lib/attrsets.nix:394:8:
while evaluating 'zipAttrsWithNames' at /var/lib/gc-of-borg/nix-test-rs-18/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-18/lib/attrsets.nix:332:33, called from /var/lib/gc-of-borg/nix-test-rs-18/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-18/lib/attrsets.nix:347:27:
while evaluating the attribute 'roundcube' at /var/lib/gc-of-borg/nix-test-rs-18/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-18/nixos/tests/all-tests.nix:181:3:
while evaluating 'handleTest' at /var/lib/gc-of-borg/nix-test-rs-18/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-18/nixos/tests/all-tests.nix:17:22, called from /var/lib/gc-of-borg/nix-test-rs-18/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-18/nixos/tests/all-tests.nix:181:15:
while evaluating 'discoverTests' at /var/lib/gc-of-borg/nix-test-rs-18/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-18/nixos/tests/all-tests.nix:13:19, called from /var/lib/gc-of-borg/nix-test-rs-18/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-18/nixos/tests/all-tests.nix:18:5:
access to path '/nix/store/72srfyn5kd1f4cln2xjapg7c675wwjxy-grahamc-aarch64-community-18' is forbidden in restricted mode

```

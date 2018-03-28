From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tachyon: 0.98.9 -> 0.99b2
Date: Wed, 28 Mar 2018 05:20:00 +0000
Message-ID: <37959.c376764828@nixpkgs.nixlore.dev>
In-Reply-To: <37959@nixpkgs.nixlore.dev>
References: <37959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37959#issuecomment-376764828
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37959&attempt_id=29e45cd8-5d7f-478c-9eb4-bb5b77de125e)

The following builds were skipped because they don't evaluate on aarch64-linux: tachyon

Partial log (click to expand)
```
Cannot nix-instantiate `tachyon' because:
[31;1merror:[0m while evaluating the attribute 'arch' of the derivation 'tachyon-0.99b2' at [1m/var/lib/gc-of-borg/nix-test-rs-12/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-12/pkgs/stdenv/generic/make-derivation.nix[0m:148:11:
Don't know what arch to select for tachyon build

```

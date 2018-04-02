From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.opencflite: fix build
Date: Mon, 02 Apr 2018 22:29:06 +0000
Message-ID: <38329.c378066599@nixpkgs.nixlore.dev>
In-Reply-To: <38329@nixpkgs.nixlore.dev>
References: <38329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38329#issuecomment-378066599
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38329&attempt_id=133b46c8-b8b1-4b03-a33b-605748dca14e)

The following builds were skipped because they don't evaluate on x86_64-darwin: darwin.opencflite

Partial log (click to expand)
```
Cannot nix-instantiate `darwin.opencflite' because:
[31;1merror:[0m while evaluating the attribute 'configureFlags' of the derivation 'opencflite-476.19.0' at [1m/private/var/lib/ofborg/builds/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-ndnd/pkgs/stdenv/generic/make-derivation.nix[0m:148:11:
value is null while a set was expected, at [1m/private/var/lib/ofborg/builds/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-ndnd/pkgs/os-specific/darwin/opencflite/default.nix[0m:12:37

```

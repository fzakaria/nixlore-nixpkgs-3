From: "Kinaan" <Kinaan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pyspark fails: `SyntaxError: invalid syntax`
Date: Tue, 28 Jul 2020 11:03:21 +0000
Message-ID: <64358.c664975944@nixpkgs.nixlore.dev>
In-Reply-To: <64358@nixpkgs.nixlore.dev>
References: <64358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64358#issuecomment-664975944
X-GitHub-Login: Kinaan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue still exists. technical details
```
nix-shell -p nix-info --run "nix-info -m"

 - system: `"x86_64-darwin"`
 - host os: `Darwin 17.7.0, macOS 10.13.6`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.2.2`
 - channels(kinaankhan): `"nixpkgs-19.09pre182717.b58ada326aa"`
 - nixpkgs: `/Users/<code dir>/external/nixpkgs/base/import.nix`
```

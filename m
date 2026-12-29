From: "4jamesccraven" <4jamesccraven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nixd
Date: Tue, 29 Dec 2026 23:58:08 +0000
Message-ID: <607435.c8204040397@nixpkgs.nixlore.dev>
In-Reply-To: <607435@nixpkgs.nixlore.dev>
References: <607435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/607435#issuecomment-8204040397
X-GitHub-Login: 4jamesccraven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm that I got a **successful** build of nixd after updating to the newest commit available to me.
```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 7.4.0, NixOS, 27.05 (Axolotl), 27.05.20261228.f4b8fa8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6+1`
 - channels(root): `""`
 - nixpkgs: `/nix/store/i2k3hlbw09d3jsfqi2prjxjix7vvpx57-source`
```
This resolves the issue for me. Sorry for the earlier confusion.

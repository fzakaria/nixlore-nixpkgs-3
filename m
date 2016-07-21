From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] midori: 0.5.8 -> 0.5.11
Date: Thu, 21 Jul 2016 09:44:43 +0000
Message-ID: <17142.c234206756@nixpkgs.nixlore.dev>
In-Reply-To: <17142@nixpkgs.nixlore.dev>
References: <17142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17142#issuecomment-234206756
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

travis failed due to lack of valaSupport as expected:

```
anonymous function at /tmp/nix-build-nixpkgs-tarball-16.09pre1234.abcdef.drv-0/nixpkgs/pkgs/development/libraries/libsoup/default.nix:1:1 called with unexpected argument ‘valaSupport’, at /tmp/nix-build-nixpkgs-tarball-16.09pre1234.abcdef.drv-0/nixpkgs/lib/customisation.nix:56:12
```

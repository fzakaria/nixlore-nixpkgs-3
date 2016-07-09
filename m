From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glmark2: 2014.03 -> 2015-06-11
Date: Sat, 09 Jul 2016 12:49:34 +0000
Message-ID: <16812.c231532964@nixpkgs.nixlore.dev>
In-Reply-To: <16812@nixpkgs.nixlore.dev>
References: <16812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16812#issuecomment-231532964
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: while querying the derivation named ‘blink-2.0.0’:

while evaluating the attribute ‘postInstall’ of the derivation ‘blink-2.0.0’ at /tmp/nix-build-nixpkgs-tarball-16.09pre1234.abcdef.drv-0/nixpkgs/pkgs/development/python-modules/generic/default.nix:111:3:

while evaluating the attribute ‘nativeBuildInputs’ of the derivation ‘gnutls-3.3.18’ at /tmp/nix-build-nixpkgs-tarball-16.09pre1234.abcdef.drv-0/nixpkgs/pkgs/development/libraries/gnutls/generic.nix:12:3:

attribute ‘nativeBuildInputs’ missing, at /tmp/nix-build-nixpkgs-tarball-16.09pre1234.abcdef.drv-0/nixpkgs/pkgs/development/libraries/gnutls/generic.nix:45:45
```

I'm pretty sure glmark2 has nothing to do with an instant messaging client or secure communication...

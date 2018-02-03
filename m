From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: odfpy build broken
Date: Sat, 03 Feb 2018 15:16:06 +0000
Message-ID: <33362.c362820639@nixpkgs.nixlore.dev>
In-Reply-To: <33362@nixpkgs.nixlore.dev>
References: <33362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33362#issuecomment-362820639
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are correct, Hydra reports build failures: https://hydra.nixos.org/build/67761002

Yet, when I select the git revision and build from it, I do get a successful build:
```
nix-build https://github.com/NixOS/nixpkgs/archive/0186286433cccbf6faf288c22df03e63e46dd94d.tar.gz  -A python2.pkgs.odfpy
```
It does build locally, so it would appear that the odd things are happening at *my* side.

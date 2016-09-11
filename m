From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make NixOS module to update apropos database
Date: Sun, 11 Sep 2016 23:39:24 +0000
Message-ID: <14472.c246212573@nixpkgs.nixlore.dev>
In-Reply-To: <14472@nixpkgs.nixlore.dev>
References: <14472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14472#issuecomment-246212573
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar I fixed up the search paths in https://github.com/NixOS/nixpkgs/issues/18521 so the system and user database build correctly now. Note the instructions for the user db especially.

Also, Ideally, I think _mandb_ and _mandb -u_ should be executed following package installations (_nixos-rebuild_ and _nix-env_).

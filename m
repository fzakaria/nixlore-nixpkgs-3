From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/affine-server: init
Date: Wed, 23 Dec 2026 00:27:49 +0000
Message-ID: <573013.r6471063279@nixpkgs.nixlore.dev>
In-Reply-To: <573013@nixpkgs.nixlore.dev>
References: <573013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573013#pullrequestreview-6471063279
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's already a [affine package](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/af/affine/package.nix) and a [affine-bin package](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/af/affine-bin/package.nix) in nixpkgs, both pointing to the same github repo. Any reason why you repackage it again as `affine-server`? Maybe they should be the same package, eventually with several outputs.

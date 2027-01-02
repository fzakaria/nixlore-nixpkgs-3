From: "SophiaH67" <SophiaH67@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: parsec-bin Failing due to constant 429s
Date: Sat, 02 Jan 2027 05:13:23 +0000
Message-ID: <609618.c8299560956@nixpkgs.nixlore.dev>
In-Reply-To: <609618@nixpkgs.nixlore.dev>
References: <609618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/609618#issuecomment-8299560956
X-GitHub-Login: SophiaH67
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having this referenced via webarchive seems very abusive of their service. Good on them for 429'ing nix fetchurl.

If we [look at archlinux](https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=parsec-bin), their PKGBUILD seems to fetch it and just have it error when there's a hash mismatch. Of course this comes with its own issues, but in my eyes is better than abusing a free internet service :/

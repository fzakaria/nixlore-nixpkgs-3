From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-20.03 pkgs.haskellPackages.shellFor missing hoogle
Date: Thu, 02 Apr 2020 00:53:41 +0000
Message-ID: <83783.c607560869@nixpkgs.nixlore.dev>
In-Reply-To: <83783@nixpkgs.nixlore.dev>
References: <83783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83783#issuecomment-607560869
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe this was fixed in `master` in https://github.com/NixOS/nixpkgs/pull/80845, but was never backported to 20.03.

If you (or anyone else) would like to test this and backport it, I'll happily merge it in.

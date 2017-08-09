From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use of `throw` in all-packages.nix breaks nix-build with almost no information given
Date: Wed, 09 Aug 2017 18:56:15 +0000
Message-ID: <28076.c321349008@nixpkgs.nixlore.dev>
In-Reply-To: <28076@nixpkgs.nixlore.dev>
References: <28076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28076#issuecomment-321349008
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was using `nix-build "<nixpkgs>" gnustep-make` rather than `nix-build "<nixpkgs>" -A pkgs.gnustep-make`.  The latter works, the former gives that strange error.  Is the `-A` flag required for `nix-build` to work?

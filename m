From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel: Add update script
Date: Wed, 22 Oct 2014 23:24:16 +0000
Message-ID: <4559.c60171706@nixpkgs.nixlore.dev>
In-Reply-To: <4559@nixpkgs.nixlore.dev>
References: <4559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4559#issuecomment-60171706
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's definitely missing dependencies / a build script. However, if you have checked out nixpkgs using git on a nixos install it works fine.

Maybe it would also be better to generate a (deps|srcs).nix file which is then imported by the manually written expressions? If we ever decide to change our current format it might not be obvious how to modify this script. I think something more along the lines of the xorg update script would be more useful.

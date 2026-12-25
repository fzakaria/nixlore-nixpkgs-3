From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] waypaper: fix build and bump to version 2.9
Date: Fri, 25 Dec 2026 22:01:47 +0000
Message-ID: <607323.c8077452512@nixpkgs.nixlore.dev>
In-Reply-To: <607323@nixpkgs.nixlore.dev>
References: <607323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607323#issuecomment-8077452512
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Version 2.9 of `waypaper` [added](https://github.com/anufrievroman/waypaper/compare/2.8...2.9) a slideshow mode.

When I try it from the GUI, it fails with the following error:
> /nix/store/...-python3-3.14.11/bin/python3.14: Error while finding module specification for 'waypaper.waypaperd' (ModuleNotFoundError: No module named 'waypaper')

When I run `waypaperd`, I get a similar error.

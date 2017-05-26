From: "armijnhemel" <armijnhemel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] WIP: hackish script to compare JSON from Guix and Nix
Date: Fri, 26 May 2017 14:02:34 +0000
Message-ID: <26105.rc118708644@nixpkgs.nixlore.dev>
In-Reply-To: <26105.rc118642374@nixpkgs.nixlore.dev>
References: <26105@nixpkgs.nixlore.dev> <26105.rc118642374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26105#discussion_r118708644
X-GitHub-Login: armijnhemel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/nix-guix-correlate.py b/maintainers/scripts/nix-guix-correlate.py
> @@ -0,0 +1,81 @@
> +#!/usr/bin/python

alright, thanks. This is still WIP of course, more comments welcome. I will try to work a bit on using the homepage attribute to correlate packages as well.

If people are interested I could also check against for example Debian (fairly straightforward), or something like libraries.io. It might be worth exploring this topic a bit more.

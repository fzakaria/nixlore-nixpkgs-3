From: "drewkett" <drewkett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update scrapy & dependencies
Date: Wed, 15 Feb 2017 19:51:08 +0000
Message-ID: <22593.c280119337@nixpkgs.nixlore.dev>
In-Reply-To: <22593@nixpkgs.nixlore.dev>
References: <22593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22593#issuecomment-280119337
X-GitHub-Login: drewkett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks fine to me, though I'd probably add a comment to the nix file explaining why the permissions patch is needed rather than having that information only be in a commit message.

I'm not using this package at the moment, so feel free to take over as maintainer if you'd like.

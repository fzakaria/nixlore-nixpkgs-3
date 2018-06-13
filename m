From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: add some more related packages
Date: Wed, 13 Jun 2018 20:36:57 +0000
Message-ID: <41764.c397077821@nixpkgs.nixlore.dev>
In-Reply-To: <41764@nixpkgs.nixlore.dev>
References: <41764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41764#issuecomment-397077821
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks!

Well, I put it there originally, so I'm kinda interested why don't you like it there? My reasoning for having it there is: "related packages" are for discoverability, `nix-env` searches by name, `meta.name` is `name` without cross-target garbage.

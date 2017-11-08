From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed: replace npm2nix with node2nix
Date: Wed, 08 Nov 2017 12:40:08 +0000
Message-ID: <31381.c342805850@nixpkgs.nixlore.dev>
In-Reply-To: <31381@nixpkgs.nixlore.dev>
References: <31381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31381#issuecomment-342805850
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Consider checking out this fetcher and see if it works for you:
https://github.com/NixOS/nixpkgs/blob/1925b4c1a06c6c03431ab45f10ef369125d57f6f/pkgs/applications/networking/instant-messengers/rambox/fetchNodeModules.nix

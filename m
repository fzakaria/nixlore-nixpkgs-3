From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Consider building unfreeRedistributable Packages
Date: Mon, 27 May 2024 23:42:14 +0000
Message-ID: <83884.c2134144351@nixpkgs.nixlore.dev>
In-Reply-To: <83884@nixpkgs.nixlore.dev>
References: <83884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83884#issuecomment-2134144351
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[zerotier](https://github.com/zerotier/ZeroTierOne) (whose bsl11 license is marked as `free = false; redistributable = true`) no longer builds on my cloud host (RAM = 1GB, Swap = 1GB) so now I've got to mess around with building locally and nix-copy-closure gimmicks every time I upgrade.

Long story short, :+1:  to Hydra building unfree redistributable packages.

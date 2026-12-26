From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aiohttp-remotes: 1.3.0 -> 1.4.0
Date: Sat, 26 Dec 2026 16:46:30 +0000
Message-ID: <591462.rc5061685438@nixpkgs.nixlore.dev>
In-Reply-To: <591462.patch.9f2bfa7ec76d@nixpkgs.nixlore.dev>
References: <591462@nixpkgs.nixlore.dev> <591462.patch.9f2bfa7ec76d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591462#discussion_r5061685438
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261226164630.A4I7iLKZYYFDeZM1MhlhnTN9lIeZenACom8hFyBEs58@z>

> diff --git a/pkgs/development/python-modules/aiohttp-remotes/default.nix b/pkgs/development/python-modules/aiohttp-remotes/default.nix
> @@ -7,28 +7,32 @@
> [...]
>      owner = "aio-libs";
>      repo = "aiohttp-remotes";
>      tag = "v${version}";
> -    hash = "sha256-/bcYrpZfO/sXc0Tcpr67GBqCu4ZSAVmUj9kzupIHHnM=";
> +    hash = "sha256-eFDUc18zGGLkc5Ip87r+UAX6+yzbFGhHo9g8m20hFk0=";
>    };
>  
> +  # flit-core 4 is not packaged yet, 3.x builds this package fine

Doesn't seem to be the case any longer. Is this change still needed?

From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] riot-desktop: use yarn2nix-moretea
Date: Mon, 26 Aug 2019 21:30:13 +0000
Message-ID: <67534.rc317807477@nixpkgs.nixlore.dev>
In-Reply-To: <67534.patch.a9ae2c055c58@nixpkgs.nixlore.dev>
References: <67534@nixpkgs.nixlore.dev> <67534.patch.a9ae2c055c58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67534#discussion_r317807477
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/riot/update-riot-desktop.sh b/pkgs/applications/networking/instant-messengers/riot/update-riot-desktop.sh
> @@ -0,0 +1,16 @@
> [...]
> +  echo "Regenerates the Yarn dependency lock files for the riot-desktop package."
> +  echo "Usage: $0 <git release tag>"
> +  exit 1
> +fi
> +
> + RIOT_WEB_SRC="https://raw.githubusercontent.com/vector-im/riot-web/$1"
> +
> + wget "$RIOT_WEB_SRC/electron_app/package.json" -O riot-desktop-package.json

Nitpick: weird indent at lines 4, 6, 12 and 14.

From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xbill: install desktop file
Date: Mon, 11 Jan 2021 15:15:33 +0000
Message-ID: <86831.rc555117482@nixpkgs.nixlore.dev>
In-Reply-To: <86831.rc517810919@nixpkgs.nixlore.dev>
References: <86831@nixpkgs.nixlore.dev> <86831.rc517810919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86831#discussion_r555117482
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/xbill/default.nix b/pkgs/games/xbill/default.nix
> @@ -17,6 +17,24 @@ stdenv.mkDerivation rec {
> [...]
> +    Comment[de]=Werden Sie diese Wingdows-Viren los!
> +    Comment[it]=Fai piazza pulita dai virus Wingdows!
> +    Icon=xbill
> +    Exec=$out/bin/xbill
> +    Terminal=false
> +    Categories=Game;ArcadeGame;
> +    Keywords=Game;Bill;Viruses
> +    EOF

Thank you, did so!

From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] nheko: 0.6.4 -> 0.7.1
Date: Sat, 25 Apr 2020 07:39:47 +0000
Message-ID: <85922.rc415006164@nixpkgs.nixlore.dev>
In-Reply-To: <85922.patch.bdcbfc77c9bd@nixpkgs.nixlore.dev>
References: <85922@nixpkgs.nixlore.dev> <85922.patch.bdcbfc77c9bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85922#discussion_r415006164
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/nheko/default.nix b/pkgs/applications/networking/instant-messengers/nheko/default.nix
> @@ -1,70 +1,72 @@
> [...]
> +, qtbase
> +, qtmacextras
> +, qtmultimedia
> +, qttools
> +, qtquickcontrols2
> +, qtgraphicaleffects
> +, mtxclient
> +, boost17x

I think you should keep `boost` here and call the package with `boost = boost17x` in all-packages.nix.

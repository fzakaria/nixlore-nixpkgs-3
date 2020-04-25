From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] nheko: 0.6.4 -> 0.7.1
Date: Sat, 25 Apr 2020 07:55:17 +0000
Message-ID: <85922.rc415008592@nixpkgs.nixlore.dev>
In-Reply-To: <85922.rc415006164@nixpkgs.nixlore.dev>
References: <85922@nixpkgs.nixlore.dev> <85922.rc415006164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85922#discussion_r415008592
X-GitHub-Login: doronbehar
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

Some people like it this way, and some people like it as I did :/ whenever I do either I'm commented... I don't have a strong opinion on this repetitive dilemma but there's no convention that I'm aware of. Maybe @rnhmjoj you could spare me please another cycle of Git checkout -> edit -> ... Git commit -> Git push -f ?

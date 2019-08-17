From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] anki: use wrapQtAppsHook to fix execution
Date: Sat, 17 Aug 2019 21:11:49 +0000
Message-ID: <66796.rc314959703@nixpkgs.nixlore.dev>
In-Reply-To: <66796.patch.39028ee8a760@nixpkgs.nixlore.dev>
References: <66796@nixpkgs.nixlore.dev> <66796.patch.39028ee8a760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66796#discussion_r314959703
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/anki/default.nix b/pkgs/games/anki/default.nix
> @@ -185,6 +191,6 @@ buildPythonApplication rec {
>        license = licenses.agpl3Plus;
>        broken = stdenv.hostPlatform.isAarch64;
>        platforms = platforms.mesaPlatforms;
> -      maintainers = with maintainers; [ the-kenny Profpatsch enzime ];
> +      maintainers = with maintainers; [ oxij the-kenny Profpatsch enzime ];

Can we sort these plz? :)

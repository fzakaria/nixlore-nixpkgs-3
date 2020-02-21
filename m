From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ssb-patchwork: 3.17.2 -> 3.17.4
Date: Fri, 21 Feb 2020 13:03:10 +0000
Message-ID: <80446.rc382569608@nixpkgs.nixlore.dev>
In-Reply-To: <80446.patch.14dd10497daa@nixpkgs.nixlore.dev>
References: <80446@nixpkgs.nixlore.dev> <80446.patch.14dd10497daa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80446#discussion_r382569608
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/ssb/patchwork/default.nix b/pkgs/applications/networking/ssb/patchwork/default.nix
> @@ -23,7 +23,7 @@ let
>      name = "ssb-patchwork";
>      exec = "${binary}/bin/ssb-patchwork";
>      icon = "ssb-patchwork.png";
> -    comment = "Decentralized messaging and sharing app";
> +    comment = "Client for the decentralized social network Secure Scuttlebutt";

Changed this so that Patchwork can be found more easily via e.g. rofi by typing "scuttlebutt" (requires customizing rofi).

I'm also open to changing `makeDesktopItem` to accept a `keywords` argument instead.

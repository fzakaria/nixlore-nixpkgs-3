From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] morty: init -> 0.2.0
Date: Fri, 16 Feb 2018 19:21:31 +0000
Message-ID: <34886.rc168847697@nixpkgs.nixlore.dev>
In-Reply-To: <34886@nixpkgs.nixlore.dev>
References: <34886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34886#discussion_r168847697
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -576,6 +577,7 @@
>        mighttpd2 = 285;
>        hass = 286;
>        monero = 287;
> +      morty = 288;

Why does this need a static uid?

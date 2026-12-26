From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpd: 0.24.20 -> 0.25.3
Date: Sat, 26 Dec 2026 15:43:26 +0000
Message-ID: <607337.rc5061415299@nixpkgs.nixlore.dev>
In-Reply-To: <607337.patch.a6b068cf0e59@nixpkgs.nixlore.dev>
References: <607337@nixpkgs.nixlore.dev> <607337.patch.a6b068cf0e59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607337#discussion_r5061415299
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261226154326.I_6YE64ww_AziWPyqywyFdoUKCN9QPNvcKuQMTpJm1E@z>

> diff --git a/pkgs/by-name/mp/mpd/package.nix b/pkgs/by-name/mp/mpd/package.nix
> @@ -197,13 +195,13 @@ let
> [...]
> +  version = "0.25.3";
>  
>    src = fetchFromGitHub {
>      owner = "MusicPlayerDaemon";
>      repo = "MPD";
>      rev = "v${finalAttrs.version}";
> -    sha256 = "sha256-+Beui0eOdXrtdK4uCO34Kat/YCZlArgMHB7FxxLNC9g=";
> +    sha256 = "sha256-EFybEhmYS4olM5Mmy5QQztdAQxjecrZ5uJDUbrKA3GE=";

While at it, let's switch to `hash`.

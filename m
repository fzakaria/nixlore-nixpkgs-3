From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vaultwarden: 1.37.5 -> 1.38.0
Date: Sun, 20 Dec 2026 21:28:19 +0000
Message-ID: <605225.rc4995101644@nixpkgs.nixlore.dev>
In-Reply-To: <605225.patch.9ea85b992e73@nixpkgs.nixlore.dev>
References: <605225@nixpkgs.nixlore.dev> <605225.patch.9ea85b992e73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605225#discussion_r4995101644
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220212819.6udyx1-gruz0bjcPI_DWeLoIXs9mCQakBANzUrhJ4mk@z>

> diff --git a/pkgs/by-name/va/vaultwarden/webvault.nix b/pkgs/by-name/va/vaultwarden/webvault.nix
> @@ -10,17 +10,17 @@
>  
>  buildNpmPackage rec {
>    pname = "vaultwarden-webvault";
> -  version = "2026.10.1+0";
> +  version = "2026.11.2+0";

Actually this should be https://github.com/dani-garcia/bw_web_builds/releases/tag/v2026.11.5 but that's missing from https://github.com/vaultwarden/vw_web_builds/tags.

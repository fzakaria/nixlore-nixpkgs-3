From: "repparw" <repparw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] t3code: split into t3code-cli and t3code-desktop
Date: Sat, 26 Dec 2026 15:05:09 +0000
Message-ID: <605884.rc5061206611@nixpkgs.nixlore.dev>
In-Reply-To: <605884.rc5021136757@nixpkgs.nixlore.dev>
References: <605884@nixpkgs.nixlore.dev> <605884.rc5021136757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605884#discussion_r5061206611
X-GitHub-Login: repparw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261226150509.ivSYoLAu7wmaAl1dSINlOciZ_WqHE3Pka62fdEpnKh4@z>

> diff --git a/pkgs/by-name/t3/t3code-cli/package.nix b/pkgs/by-name/t3/t3code-cli/package.nix
> @@ -100,7 +100,7 @@ let
>  
>  in
>  symlinkJoin (finalAttrs: {
> -  pname = "t3code";
> +  pname = "t3code-cli";

sounds like that should be fixed in nixpkgs instead, no? should be kept up to date. or is it lagging on playwright side?

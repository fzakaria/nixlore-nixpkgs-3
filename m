From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.glocaltokens: 0.7.3 -> 2.0.0
Date: Mon, 30 Nov 2026 22:24:35 +0000
Message-ID: <594930.rc4746379231@nixpkgs.nixlore.dev>
In-Reply-To: <594930.patch.d954d2039242@nixpkgs.nixlore.dev>
References: <594930@nixpkgs.nixlore.dev> <594930.patch.d954d2039242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594930#discussion_r4746379231
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261130222435.YVVQWkvPk74n83cHvlSG4whHE0TiAL_bIGy80edqITk@z>

> diff --git a/pkgs/development/python-modules/glocaltokens/default.nix b/pkgs/development/python-modules/glocaltokens/default.nix
> @@ -8,62 +8,65 @@
> [...]
> +  trustme,
>  }:
>  
> -buildPythonPackage rec {
> +buildPythonPackage (finalAttrs: {
>    pname = "glocaltokens";
> -  version = "0.7.6";
> +  version = "2.0.0";

Can we update to the latest version?

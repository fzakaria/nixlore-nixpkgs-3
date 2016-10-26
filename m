From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: 5.1.6 -> 5.1.8 for many CVEs:
Date: Wed, 26 Oct 2016 21:57:17 +0000
Message-ID: <19887.rc85229337@nixpkgs.nixlore.dev>
In-Reply-To: <19887.patch.69e8bac9cd1b@nixpkgs.nixlore.dev>
References: <19887@nixpkgs.nixlore.dev> <19887.patch.69e8bac9cd1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19887#discussion_r85229337
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/virtualbox/default.nix b/pkgs/applications/virtualization/virtualbox/default.nix
> @@ -81,7 +81,7 @@ in stdenv.mkDerivation {
>    '';
>  
>    patches = optional enableHardening ./hardened.patch
> -    ++ [ ./libressl.patch ./qtx11extras.patch ];
> +    ++ [ ./qtx11extras.patch ];

You forgot to delete the patch file as well.

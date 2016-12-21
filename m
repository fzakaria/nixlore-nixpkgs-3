From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] WIP: Roundup 14
Date: Wed, 21 Dec 2016 15:05:45 +0000
Message-ID: <21335.rc93453823@nixpkgs.nixlore.dev>
In-Reply-To: <21335@nixpkgs.nixlore.dev>
References: <21335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21335#discussion_r93453823
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/samba/4.x.nix b/pkgs/servers/samba/4.x.nix
> @@ -19,11 +19,11 @@ with lib;
>  
>  stdenv.mkDerivation rec {
>    name = "samba-${version}";
> -  version = "4.4.6";
> +  version = "4.4.8";

Do we still want this given that https://github.com/NixOS/nixpkgs/commit/b0a1028a1a18932aced53f36f0a80a3a213f91e4 is in staging?

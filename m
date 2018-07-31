From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] package GNOME Builder
Date: Tue, 31 Jul 2018 07:45:59 +0000
Message-ID: <44217.rc206425263@nixpkgs.nixlore.dev>
In-Reply-To: <44217.patch.f2434d120855@nixpkgs.nixlore.dev>
References: <44217@nixpkgs.nixlore.dev> <44217.patch.f2434d120855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44217#discussion_r206425263
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/gnome-builder/default.nix b/pkgs/applications/editors/gnome-builder/default.nix
> @@ -73,6 +73,8 @@ in stdenv.mkDerivation {
>      webkitgtk
>    ];
>  
> +  outputDevdoc = "out";

I would just use devdoc output  his is optional.

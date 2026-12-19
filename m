From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yanone-kaffeesatz: build from source, use installFonts
Date: Sat, 19 Dec 2026 22:36:19 +0000
Message-ID: <531833.rc4990278392@nixpkgs.nixlore.dev>
In-Reply-To: <531833.rc4849817398@nixpkgs.nixlore.dev>
References: <531833@nixpkgs.nixlore.dev> <531833.rc4849817398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531833#discussion_r4990278392
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219223619.0duDnZUeCwpT0MSrzVK60vmfv0ri_9ONnUlhVllzb6A@z>

> diff --git a/pkgs/by-name/ya/yanone-kaffeesatz/package.nix b/pkgs/by-name/ya/yanone-kaffeesatz/package.nix
> @@ -1,32 +1,73 @@
> [...]
> +  python3Packages,
> +  installFonts,
>  }:
>  
>  stdenvNoCC.mkDerivation {
>    pname = "yanone-kaffeesatz";
> -  version = "2004";
> +  version = "2.003-unstable-2023-12-13";

2.003 is reported in gnome fonts info panel

https://github.com/user-attachments/assets/771cca4b-920f-4a5a-9e81-f008d60c3f55

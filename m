From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Gnome 3.32
Date: Sat, 16 Mar 2019 20:52:32 +0000
Message-ID: <57027.rc266214741@nixpkgs.nixlore.dev>
In-Reply-To: <57027.patch.a31bdd64aff3@nixpkgs.nixlore.dev>
References: <57027@nixpkgs.nixlore.dev> <57027.patch.a31bdd64aff3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57027#discussion_r266214741
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/misc/shared-mime-info/default.nix b/pkgs/data/misc/shared-mime-info/default.nix
> @@ -1,13 +1,13 @@
> [...]
>  , libxml2, glib}:
>  
> -let version = "1.10"; in
> +let version = "1.12"; in
>  stdenv.mkDerivation rec {
>    name = "shared-mime-info-${version}";
>  
>    src = fetchurl {

Maybe we should switch to `fetchFromGitLab` to avoid the hash.

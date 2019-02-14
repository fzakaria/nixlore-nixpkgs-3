From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] exiv2: 0.26.x -> 0.27.x
Date: Thu, 14 Feb 2019 12:19:24 +0000
Message-ID: <50496.rc256809217@nixpkgs.nixlore.dev>
In-Reply-To: <50496.patch.f36a2adf824d@nixpkgs.nixlore.dev>
References: <50496@nixpkgs.nixlore.dev> <50496.patch.f36a2adf824d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50496#discussion_r256809217
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/misc/gexiv2/default.nix b/pkgs/desktops/gnome-3/misc/gexiv2/default.nix
> @@ -12,6 +14,14 @@ stdenv.mkDerivation rec {
>      sha256 = "1vf0zv92p9hybdhn7zx53h3ia53ph97a21xz8rfk877xlr5261l8";
>    };
>  
> +  patches = [
> +    (fetchpatch { # should be included in the following release

gexiv2 0.10.10 is in master now.

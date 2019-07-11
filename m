From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix build for gimp-with-plugins against exiv2 0.27.1
Date: Thu, 11 Jul 2019 01:33:05 +0000
Message-ID: <64607.rc302333151@nixpkgs.nixlore.dev>
In-Reply-To: <64607.patch.38b057f6ca65@nixpkgs.nixlore.dev>
References: <64607@nixpkgs.nixlore.dev> <64607.patch.38b057f6ca65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64607#discussion_r302333151
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/ufraw/default.nix b/pkgs/applications/graphics/ufraw/default.nix
> @@ -13,6 +13,17 @@ stdenv.mkDerivation rec {
>      sha256 = "0pm216pg0vr44gwz9vcvq3fsf8r5iayljhf5nis2mnw7wn6d5azp";
>    };
>  
> +  patches = [

See review at #64353.

Those patches could be improved.

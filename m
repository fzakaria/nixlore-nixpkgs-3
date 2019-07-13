From: "neilmayhew" <neilmayhew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix build for gimp-with-plugins against exiv2 0.27.1
Date: Sat, 13 Jul 2019 22:04:46 +0000
Message-ID: <64607.rc303220288@nixpkgs.nixlore.dev>
In-Reply-To: <64607.rc302333151@nixpkgs.nixlore.dev>
References: <64607@nixpkgs.nixlore.dev> <64607.rc302333151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64607#discussion_r303220288
X-GitHub-Login: neilmayhew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/ufraw/default.nix b/pkgs/applications/graphics/ufraw/default.nix
> @@ -13,6 +13,17 @@ stdenv.mkDerivation rec {
>      sha256 = "0pm216pg0vr44gwz9vcvq3fsf8r5iayljhf5nis2mnw7wn6d5azp";
>    };
>  
> +  patches = [

> Sorry I didn't notice your PR before opening this one.

No worries. It might have helped if I'd created an issue as well as a PR. I'll make sure to do that in future.

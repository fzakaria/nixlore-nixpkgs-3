From: "bignaux" <bignaux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [wip] appimageTools: add a new buildAppImage wrapper
Date: Mon, 09 Mar 2020 17:43:42 +0000
Message-ID: <82158.rc389854812@nixpkgs.nixlore.dev>
In-Reply-To: <82158.rc389850868@nixpkgs.nixlore.dev>
References: <82158@nixpkgs.nixlore.dev> <82158.rc389850868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82158#discussion_r389854812
X-GitHub-Login: bignaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/appimage-packages.nix b/pkgs/top-level/appimage-packages.nix
> @@ -0,0 +1,64 @@
> [...]
> +      meta = {
> +        license = stdenv.lib.licenses.unfree;
> +        platforms = [ "x86_64-linux" ];
> +        description = throw "please write meta.description";
> +      } // attrs.meta;
> +  });
> +
> +  beakerbrowser = buildAppImage rec {

i need examples to make the thing, and i took some that will find maintainer soon, @kamilchm ... or people needs it or colobot i just think was fun to provide as it to children.

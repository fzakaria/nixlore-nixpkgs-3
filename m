From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Many packages used in computer animation industry
Date: Wed, 18 Oct 2017 00:36:08 +0000
Message-ID: <30503.rc145292113@nixpkgs.nixlore.dev>
In-Reply-To: <30503.patch.db6e674bc8b0@nixpkgs.nixlore.dev>
References: <30503@nixpkgs.nixlore.dev> <30503.patch.db6e674bc8b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30503#discussion_r145292113
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/alembic/default.nix b/pkgs/development/libraries/alembic/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +  meta = with stdenv.lib; {
> +    description = "An open framework for storing and sharing scene data";
> +    homepage = "http://alembic.io/";
> +    license = {
> +      fullName = "Alembic License";
> +      url = "https://github.com/alembic/alembic/blob/master/LICENSE.txt";
> +    };

This is bsd3 license is it not?

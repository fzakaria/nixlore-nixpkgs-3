From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] broadcom_sta: fix build on 5.6
Date: Wed, 15 Apr 2020 19:00:56 +0000
Message-ID: <84736.rc409067010@nixpkgs.nixlore.dev>
In-Reply-To: <84736.patch.2fe46af6d729@nixpkgs.nixlore.dev>
References: <84736@nixpkgs.nixlore.dev> <84736.patch.2fe46af6d729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84736#discussion_r409067010
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/broadcom-sta/default.nix b/pkgs/os-specific/linux/broadcom-sta/default.nix
> @@ -35,6 +35,8 @@ stdenv.mkDerivation {
>      ./linux-4.12.patch
>      ./linux-4.15.patch
>      ./linux-5.1.patch
> +    # source: https://salsa.debian.org/Herrie82-guest/broadcom-sta/-/commit/247307926e5540ad574a17c062c8da76990d056f
> +    ./linux-5.6.patch

is this patch any different than the one on salsa? (one could fetch https://salsa.debian.org/Herrie82-guest/broadcom-sta/-/raw/247307926e5540ad574a17c062c8da76990d056f/debian/patches/16-linux56.patch)

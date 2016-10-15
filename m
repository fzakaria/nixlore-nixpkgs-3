From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fetchdata and fetchmulti
Date: Sat, 15 Oct 2016 12:18:22 +0000
Message-ID: <19540.rc83531089@nixpkgs.nixlore.dev>
In-Reply-To: <19540.patch.f4e939efcbbf@nixpkgs.nixlore.dev>
References: <19540@nixpkgs.nixlore.dev> <19540.patch.f4e939efcbbf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19540#discussion_r83531089
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/renoise/default.nix b/pkgs/applications/audio/renoise/default.nix
> @@ -1,36 +1,36 @@
> [...]
> +      sha256 = "0dgqvib4xh2yhgh2wajj11wsb6xiiwgfkhyz32g8vnyaij5q8f58";
> +    };
> +    "i686-linux" = {
> +      fetcher = "requireFile";
> +      url = "http://backstage.renoise.com/frontend/app/index.html#/login";
> +      name = "rns_3_0_1_reg_x86.tar.gz";
> +      sha256 = "1swax2jz0gswdpzz8alwjfd8rhigc2yfspj7p8wvdvylqrf7n8q7";
> +    };

Whooaa! Cool!!

From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Many packages used in computer animation industry
Date: Wed, 18 Oct 2017 00:36:26 +0000
Message-ID: <30503.rc145292152@nixpkgs.nixlore.dev>
In-Reply-To: <30503.patch.d99e00c9d88f@nixpkgs.nixlore.dev>
References: <30503@nixpkgs.nixlore.dev> <30503.patch.d99e00c9d88f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30503#discussion_r145292152
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openfx/default.nix b/pkgs/development/libraries/openfx/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  meta = with stdenv.lib; {
> +    description = "Image processing plug-in standard";
> +    homepage = "http://openeffects.org/";
> +    license = {
> +      fullName = "OpenFX license";
> +      url = "https://github.com/ofxa/openfx/blob/master/Support/LICENSE";
> +    };

bsd3?

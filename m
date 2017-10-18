From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Many packages used in computer animation industry
Date: Wed, 18 Oct 2017 00:36:51 +0000
Message-ID: <30503.rc145292200@nixpkgs.nixlore.dev>
In-Reply-To: <30503.patch.7f83bf42617a@nixpkgs.nixlore.dev>
References: <30503@nixpkgs.nixlore.dev> <30503.patch.7f83bf42617a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30503#discussion_r145292200
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ptex/default.nix b/pkgs/development/libraries/ptex/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +  meta = with stdenv.lib; {
> +    description = "Per-Face Texture Mapping for Production Rendering";
> +    homepage = "http://ptex.us/";
> +    license = {
> +      fullName = "Ptex License";
> +      url = "http://ptex.us/documentation.html";
> +    };

bsd3?

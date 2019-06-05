From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] qtikz: unstable-20161122 -> 0.12
Date: Wed, 05 Jun 2019 15:50:20 +0000
Message-ID: <62733.rc290811644@nixpkgs.nixlore.dev>
In-Reply-To: <62733.patch.3277a77ebb86@nixpkgs.nixlore.dev>
References: <62733@nixpkgs.nixlore.dev> <62733.patch.3277a77ebb86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62733#discussion_r290811644
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/ktikz/default.nix b/pkgs/applications/graphics/ktikz/default.nix
> @@ -8,16 +9,21 @@
> [...]
>    };
>  
> +  patches = [ (fetchurl {
> +    url = "https://github.com/fhackenberger/ktikz/commit/972685a406517bb85eb561f2c8e26f029eacd7db.patch";
> +    sha256 = "16jwsl18marfw5m888vwxdd1h7cqa37rkfqgirzdliacb1cr4f58";
> +  })];
> +
>    meta = with stdenv.lib; {

Please add ``homepage``.

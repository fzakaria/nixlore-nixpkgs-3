From: "mrVanDalo" <mrVanDalo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwig-studio3: 3.1.2 -> 3.1.3
Date: Sat, 28 Mar 2020 02:14:27 +0000
Message-ID: <82635.rc399606800@nixpkgs.nixlore.dev>
In-Reply-To: <82635.rc398329674@nixpkgs.nixlore.dev>
References: <82635@nixpkgs.nixlore.dev> <82635.rc398329674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82635#discussion_r399606800
X-GitHub-Login: mrVanDalo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/bitwig-studio/bitwig-studio3.nix b/pkgs/applications/audio/bitwig-studio/bitwig-studio3.nix
> @@ -1,17 +1,16 @@
> [...]
> -  version = "3.1.2";
> +  version = "3.1.3";
>  
>    src = fetchurl {
> -    url = "https://downloads.bitwig.com/stable/${version}/bitwig-studio-${version}.deb";
> -    sha256 = "07djn52lz43ls6fa4k1ncz3m1nc5zv2j93hwyavnr66r0hlqy7l9";
> +    url =
> +      "https://downloads.bitwig.com/stable/${version}/bitwig-studio-${version}.deb";

Can do, but this is the output of `nixfmt` I don't format my files manually.

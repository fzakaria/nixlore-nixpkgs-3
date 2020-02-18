From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] octave: Use qt5 and other improvements
Date: Tue, 18 Feb 2020 16:30:59 +0000
Message-ID: <79864.rc380788227@nixpkgs.nixlore.dev>
In-Reply-To: <79864.patch.3fa64cd5de6a@nixpkgs.nixlore.dev>
References: <79864@nixpkgs.nixlore.dev> <79864.patch.3fa64cd5de6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79864#discussion_r380788227
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14390,9 +14432,17 @@ in
> [...]
> +  sundials_3 = callPackage ../development/libraries/sundials/3.x.nix {
> +    python = python3;
> +  };
>  
> -  sundials_3 = callPackage ../development/libraries/sundials/3.x.nix { };
> +  sundials_2 = callPackage ../development/libraries/sundials/2.x.nix {
> +    python = python3;
> +  };

Same as above.

From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Sage on nixos
Date: Thu, 28 Jun 2018 17:03:59 +0000
Message-ID: <39981.rc198915603@nixpkgs.nixlore.dev>
In-Reply-To: <39981.patch.17e6b391eb6b@nixpkgs.nixlore.dev>
References: <39981@nixpkgs.nixlore.dev> <39981.patch.17e6b391eb6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39981#discussion_r198915603
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/sage/pybrial.nix b/pkgs/applications/science/math/sage/pybrial.nix
> @@ -0,0 +1,29 @@
> [...]
> +    src = fetchFromGitHub {
> +      owner = "BRiAl";
> +      repo = "BRiAl";
> +      rev = "${version}";
> +      sha256 = "0qy4cwy7qrk4zg151cmws5cglaa866z461cnj9wdnalabs7v7qbg";
> +    };
> +
> +    preConfigure = "cd sage-brial";

is `sourceRoot` an option here?

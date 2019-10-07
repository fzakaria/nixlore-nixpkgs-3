From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] treewide: mark some broken stuff as broken (WIP)
Date: Mon, 07 Oct 2019 15:39:53 +0000
Message-ID: <70643.rc332092121@nixpkgs.nixlore.dev>
In-Reply-To: <70643.patch.8706020f1912@nixpkgs.nixlore.dev>
References: <70643@nixpkgs.nixlore.dev> <70643.patch.8706020f1912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70643#discussion_r332092121
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/sequoia/default.nix b/pkgs/tools/security/sequoia/default.nix
> @@ -87,5 +87,6 @@ rustPlatform.buildRustPackage rec {
>      license = licenses.gpl3;
>      maintainers = with maintainers; [ minijackson doronbehar ];
>      platforms = platforms.all;
> +    broken = true;

this maintainer is fairly active, I'll open an issue for you to link here so we can direct it to the maintainer.
(marking it as broken is fine)

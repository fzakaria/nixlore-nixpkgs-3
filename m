From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] 19.09 zhf mark broken
Date: Mon, 07 Oct 2019 15:54:59 +0000
Message-ID: <70645.rc332100145@nixpkgs.nixlore.dev>
In-Reply-To: <70645.patch.f68f0a84f4c4@nixpkgs.nixlore.dev>
References: <70645@nixpkgs.nixlore.dev> <70645.patch.f68f0a84f4c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70645#discussion_r332100145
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

please link https://github.com/NixOS/nixpkgs/issues/70646

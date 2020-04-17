From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Mark broken master
Date: Fri, 17 Apr 2020 19:54:29 +0000
Message-ID: <85417.rc410438952@nixpkgs.nixlore.dev>
In-Reply-To: <85417.patch.b342ca9c8e13@nixpkgs.nixlore.dev>
References: <85417@nixpkgs.nixlore.dev> <85417.patch.b342ca9c8e13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85417#discussion_r410438952
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/surf-display/default.nix b/pkgs/desktops/surf-display/default.nix
> @@ -53,5 +53,6 @@ stdenv.mkDerivation rec {
>      maintainers = with maintainers; [ etu ];
>      license = licenses.gpl2;
>      platforms = platforms.linux;
> +    broken = true;

surf-display is not broken on master: https://hydra.nixos.org/jobset/nixpkgs/trunk/jobs-tab?filter=surf-display

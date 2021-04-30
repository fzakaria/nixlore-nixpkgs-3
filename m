From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Add Themix GUI theme designer (a.k.a. Oomox) packages
Date: Fri, 30 Apr 2021 12:40:00 +0000
Message-ID: <87054.rc623844896@nixpkgs.nixlore.dev>
In-Reply-To: <87054.patch.9dd4ec7686cb@nixpkgs.nixlore.dev>
References: <87054@nixpkgs.nixlore.dev> <87054.patch.9dd4ec7686cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87054#discussion_r623844896
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/themix/theme-oomox/default.nix b/pkgs/applications/misc/themix/theme-oomox/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "themix-theme-oomox";
> +  version = "1.12.r2.g0db28619";
> +
> +  src = fetchFromGitHub {
> +    owner = "themix-project";
> +    repo = "oomox-gtk-theme";
> +    rev = "e0d729510791b4797e80610b73b5beea07673b10";

Why are we not fetching https://github.com/themix-project/oomox-gtk-theme/releases/tag/1.12?

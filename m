From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kicad-unstable-small: init to build kicad-unstable's base on hydra
Date: Tue, 17 Mar 2020 04:24:57 +0000
Message-ID: <82634.rc393438120@nixpkgs.nixlore.dev>
In-Reply-To: <82634.patch.2d3d8c4d6676@nixpkgs.nixlore.dev>
References: <82634@nixpkgs.nixlore.dev> <82634.patch.2d3d8c4d6676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82634#discussion_r393438120
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/kicad/versions.nix b/pkgs/applications/science/electronics/kicad/versions.nix
> @@ -27,25 +27,25 @@
>    };
>    "kicad-unstable" = {
>      kicadVersion = {
> -      version =			"2020-02-10";
> +      version =			"2020-03-16";

According to the guidelines, the commit message should be "kicad-unstable: 2020-02-10 -> 2020-03-16"

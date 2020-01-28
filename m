From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cinnamon.updateScript: add updateScript
Date: Tue, 28 Jan 2020 22:52:20 +0000
Message-ID: <78729.rc372103909@nixpkgs.nixlore.dev>
In-Reply-To: <78729.patch.ccd339439fe7@nixpkgs.nixlore.dev>
References: <78729@nixpkgs.nixlore.dev> <78729.patch.ccd339439fe7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78729#discussion_r372103909
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/cinnamon/gh_update/default.nix b/pkgs/desktops/cinnamon/gh_update/default.nix
> @@ -0,0 +1,13 @@
> +{}:
> +
> +let
> +  pkgs = import ../../../../. { };
> +  nixNodePackage = builtins.fetchGit {

This could maybe be integrated into nixpkgs

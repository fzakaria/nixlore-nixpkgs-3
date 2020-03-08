From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-codereview: init at 2020-01-15
Date: Sun, 08 Mar 2020 16:43:54 +0000
Message-ID: <81966.rc389385812@nixpkgs.nixlore.dev>
In-Reply-To: <81966.rc389350401@nixpkgs.nixlore.dev>
References: <81966@nixpkgs.nixlore.dev> <81966.rc389350401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81966#discussion_r389385812
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git-codereview/default.nix b/pkgs/applications/version-management/git-and-tools/git-codereview/default.nix
> @@ -0,0 +1,21 @@
> +{ lib, buildGoPackage, fetchFromGitHub }:
> +
> +buildGoPackage {

They don't have any external dependencies, so I'm unsure what you're expecting the `deps.nix` to contain.

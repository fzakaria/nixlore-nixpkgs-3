From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cedille: init at v1.0.0
Date: Sun, 14 Oct 2018 15:12:39 +0000
Message-ID: <48288.rc224996273@nixpkgs.nixlore.dev>
In-Reply-To: <48288.patch.43ae33728bac@nixpkgs.nixlore.dev>
References: <48288@nixpkgs.nixlore.dev> <48288.patch.43ae33728bac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48288#discussion_r224996273
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/cedille/default.nix b/pkgs/applications/science/logic/cedille/default.nix
> @@ -0,0 +1,37 @@
> +{ stdenv, fetchFromGitHub, alex, happy, Agda, agdaIowaStdlib,
> +  glibcLocales, ghcWithPackages }:
> +let
> +in

empty let in

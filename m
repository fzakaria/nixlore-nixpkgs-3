From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Agda rework
Date: Thu, 14 May 2020 19:46:05 +0000
Message-ID: <76653.rc425388524@nixpkgs.nixlore.dev>
In-Reply-To: <76653.rc425323128@nixpkgs.nixlore.dev>
References: <76653@nixpkgs.nixlore.dev> <76653.rc425323128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76653#discussion_r425388524
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
> @@ -181,6 +181,7 @@ let
>        haskell.compiler = packagePlatforms pkgs.haskell.compiler;
>        haskellPackages = packagePlatforms pkgs.haskellPackages;
>        idrisPackages = packagePlatforms pkgs.idrisPackages;
> +      agda = packagePlatforms pkgs.agda;

Yes, please.

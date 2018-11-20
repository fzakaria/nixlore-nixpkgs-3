From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyCA: init at 2.1
Date: Tue, 20 Nov 2018 13:23:30 +0000
Message-ID: <50834.rc234999135@nixpkgs.nixlore.dev>
In-Reply-To: <50834.patch.fbbfc7a36f89@nixpkgs.nixlore.dev>
References: <50834@nixpkgs.nixlore.dev> <50834.patch.fbbfc7a36f89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50834#discussion_r234999135
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -4650,6 +4650,23 @@ in {
>  
>    tvdb_api = callPackage ../development/python-modules/tvdb_api { };
>  
> +  sdnotify = buildPythonPackage rec {

This should be a separate commit and a separate file, not inlined.

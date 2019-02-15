From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Allow skipping the use of the PYTHONNOUSERSITE variable
Date: Fri, 15 Feb 2019 07:18:15 +0000
Message-ID: <51641.rc257126056@nixpkgs.nixlore.dev>
In-Reply-To: <51641.patch.a3f24daa7bc5@nixpkgs.nixlore.dev>
References: <51641@nixpkgs.nixlore.dev> <51641.patch.a3f24daa7bc5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51641#discussion_r257126056
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/wrapper.nix b/pkgs/development/interpreters/python/wrapper.nix
> @@ -3,6 +3,7 @@
>  , extraOutputsToInstall ? []
>  , postBuild ? ""
>  , ignoreCollisions ? false
> +, skipNoUserSite ? false

same here

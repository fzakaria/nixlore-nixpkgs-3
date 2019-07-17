From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codespell: init at 1.15.0
Date: Wed, 17 Jul 2019 18:30:54 +0000
Message-ID: <63673.rc304580942@nixpkgs.nixlore.dev>
In-Reply-To: <63673.patch.2b8db09be6d7@nixpkgs.nixlore.dev>
References: <63673@nixpkgs.nixlore.dev> <63673.patch.2b8db09be6d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63673#discussion_r304580942
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -342,6 +342,8 @@ in {
>  
>    cozy = callPackage ../development/python-modules/cozy { };
>  
> +  codespell = callPackage ../development/tools/codespell { };

Top level comment in `python-packages.nix`:
```
# Expressions for Python libraries are supposed to be in `pkgs/development/python-modules/<name>/default.nix`.
# Python packages that do not need to be available for each interpreter version do not belong in this packages set.
```

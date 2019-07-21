From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pythonPackages.cherrypy: fix build
Date: Sun, 21 Jul 2019 15:53:31 +0000
Message-ID: <65217.rc305624654@nixpkgs.nixlore.dev>
In-Reply-To: <65217.patch.2b4495246a71@nixpkgs.nixlore.dev>
References: <65217@nixpkgs.nixlore.dev> <65217.patch.2b4495246a71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65217#discussion_r305624654
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -4651,6 +4651,8 @@ in {
>  
>    setuptools_scm = callPackage ../development/python-modules/setuptools_scm { };
>  
> +  setuptools_scm_git_archive = callPackage ../development/python-modules/setuptools_scm_git_archive { };

please use dashes

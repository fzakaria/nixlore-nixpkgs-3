From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lammps: update, hoomd-blue, dl_poly: init
Date: Tue, 30 Oct 2018 18:22:30 +0000
Message-ID: <46667.rc229429784@nixpkgs.nixlore.dev>
In-Reply-To: <46667.rc228067542@nixpkgs.nixlore.dev>
References: <46667@nixpkgs.nixlore.dev> <46667.rc228067542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46667#discussion_r229429784
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -366,6 +366,14 @@ in {
>  
>    hdmedians = callPackage ../development/python-modules/hdmedians { };
>  
> +  hoomd-blue = callPackage ../applications/science/molecular-dynamics/hoomd-blue {

Fixed. I have used `toPythonModule` and the package has been moved to `python-modules`.

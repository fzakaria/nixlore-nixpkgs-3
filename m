From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] CNVkit: init 0.9.6
Date: Sun, 28 Jul 2019 10:27:08 +0000
Message-ID: <64321.rc307995087@nixpkgs.nixlore.dev>
In-Reply-To: <64321.patch.f889214bc164@nixpkgs.nixlore.dev>
References: <64321@nixpkgs.nixlore.dev> <64321.patch.f889214bc164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64321#discussion_r307995087
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -346,6 +346,8 @@ in {
>  
>    clustershell = callPackage ../development/python-modules/clustershell { };
>  
> +  CNVkit = callPackage ../applications/science/biology/cnvkit { };

update ref to python-modules/

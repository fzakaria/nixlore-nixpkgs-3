From: "wd15" <wd15@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.fipy: init at 3.3
Date: Thu, 18 Jul 2019 22:00:44 +0000
Message-ID: <65035.rc305132541@nixpkgs.nixlore.dev>
In-Reply-To: <65035.rc305055403@nixpkgs.nixlore.dev>
References: <65035@nixpkgs.nixlore.dev> <65035.rc305055403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65035#discussion_r305132541
X-GitHub-Login: wd15
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6367,6 +6367,11 @@ in
>  
>    trilium = callPackage ../applications/office/trilium { };
>  
> +  # trilinos = callPackage ../development/libraries/science/math/trilinos {

Removed this from commit history now

From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] b4: init at 0.4.0
Date: Sun, 03 May 2020 21:17:31 +0000
Message-ID: <86558.rc419161541@nixpkgs.nixlore.dev>
In-Reply-To: <86558.rc419144638@nixpkgs.nixlore.dev>
References: <86558@nixpkgs.nixlore.dev> <86558.rc419144638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86558#discussion_r419161541
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -490,6 +490,8 @@ in {
>  
>    azure-multiapi-storage = callPackage ../development/python-modules/azure-multiapi-storage { };
>  
> +  b4 = callPackage ../applications/version-management/git-and-tools/b4 { };

It is a application though, a commandline utility.

From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pythonPackages.rotate-backups: init at 6.0
Date: Wed, 17 Jul 2019 17:10:29 +0000
Message-ID: <64989.rc304546295@nixpkgs.nixlore.dev>
In-Reply-To: <64989.patch.3d91e7fde081@nixpkgs.nixlore.dev>
References: <64989@nixpkgs.nixlore.dev> <64989.patch.3d91e7fde081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64989#discussion_r304546295
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -2311,6 +2311,22 @@ in {
> [...]
> +
> +  update-dotdee = callPackage ../development/python-modules/update-dotdee { };
> +
> +  executor = callPackage ../development/python-modules/executor { };
> +
> +  coloredlogs = callPackage ../development/python-modules/coloredlogs { };
> +
> +  rotate-backups = callPackage ../tools/backup/rotate-backups { };

I personally would like to see this dispersed in some attempt to alphabetize them among the other packages.

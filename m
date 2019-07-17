From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pythonPackages.rotate-backups: init at 6.0
Date: Wed, 17 Jul 2019 17:55:56 +0000
Message-ID: <64989.rc304565550@nixpkgs.nixlore.dev>
In-Reply-To: <64989.rc304546295@nixpkgs.nixlore.dev>
References: <64989@nixpkgs.nixlore.dev> <64989.rc304546295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64989#discussion_r304565550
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

i agree in general as well, that's why i said attempted :) usually i search for "  r" which will give me the first entry which begin with r as a package definition, then just go from there.

From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildbot: 1.8.1 -> 2.1.0
Date: Thu, 21 Mar 2019 03:54:00 +0000
Message-ID: <57988.rc267619647@nixpkgs.nixlore.dev>
In-Reply-To: <57988.rc267617804@nixpkgs.nixlore.dev>
References: <57988@nixpkgs.nixlore.dev> <57988.rc267617804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57988#discussion_r267619647
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -49,11 +49,11 @@ mapAliases ({
> [...]
> -  buildbot-pkg = pythonPackages.buildbot-pkg; # added 2018-10-11
> -  buildbot-ui = pythonPackages.buildbot-ui; # added 2018-10-11
> -  buildbot-worker = pythonPackages.buildbot-worker; # added 2018-10-11
> +  buildbot = python3Packages.buildbot; # added 2018-10-11
> +  buildbot-full = python3Packages.buildbot-full; # added 2018-10-11
> +  buildbot-pkg = python3Packages.buildbot-pkg; # added 2018-10-11
> +  buildbot-ui = python3Packages.buildbot-ui; # added 2018-10-11
> +  buildbot-worker = python3Packages.buildbot-worker; # added 2018-10-11

Done

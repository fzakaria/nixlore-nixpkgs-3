From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] init openra-mods
Date: Wed, 02 Jan 2019 00:50:27 +0000
Message-ID: <53163.rc244652822@nixpkgs.nixlore.dev>
In-Reply-To: <53163.patch.de396e1cab57@nixpkgs.nixlore.dev>
References: <53163@nixpkgs.nixlore.dev> <53163.patch.de396e1cab57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53163#discussion_r244652822
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/openra-mods/Makefile-ca.patch b/pkgs/games/openra-mods/Makefile-ca.patch
> @@ -0,0 +1,25 @@
> +diff --git a/Makefile b/Makefile

You are providing a bunch of patches that deactivate fetch-engine.sh. Why not just replace the file itself to a script that does no-op or a symlink to `${coreutils}/bin/true`?

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Add Themix GUI theme designer (a.k.a. Oomox) packages
Date: Fri, 30 Apr 2021 12:40:24 +0000
Message-ID: <87054.rc623845138@nixpkgs.nixlore.dev>
In-Reply-To: <87054.patch.b76e3bed8067@nixpkgs.nixlore.dev>
References: <87054@nixpkgs.nixlore.dev> <87054.patch.b76e3bed8067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87054#discussion_r623845138
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/themix/import-images/default.nix b/pkgs/applications/misc/themix/import-images/default.nix
> @@ -0,0 +1,33 @@
> +{ lib, stdenv, themix-gui, python3
> +, enableColorthief ? true
> +, enableColorz ? true
> +, enableHaishoku ? true

Would anyone want to disable these?

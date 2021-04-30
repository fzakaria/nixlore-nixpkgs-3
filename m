From: "mnacamura" <mnacamura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Add Themix GUI theme designer (a.k.a. Oomox) packages
Date: Fri, 30 Apr 2021 13:43:47 +0000
Message-ID: <87054.rc623888064@nixpkgs.nixlore.dev>
In-Reply-To: <87054.rc623845138@nixpkgs.nixlore.dev>
References: <87054@nixpkgs.nixlore.dev> <87054.rc623845138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87054#discussion_r623888064
X-GitHub-Login: mnacamura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/themix/import-images/default.nix b/pkgs/applications/misc/themix/import-images/default.nix
> @@ -0,0 +1,33 @@
> +{ lib, stdenv, themix-gui, python3
> +, enableColorthief ? true
> +, enableColorz ? true
> +, enableHaishoku ? true

Right. Removed these options.

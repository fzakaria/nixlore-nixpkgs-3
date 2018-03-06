From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] i3-wk-switch: init at 484f840
Date: Tue, 06 Mar 2018 00:15:17 +0000
Message-ID: <36363.rc172372954@nixpkgs.nixlore.dev>
In-Reply-To: <36363.rc172367668@nixpkgs.nixlore.dev>
References: <36363@nixpkgs.nixlore.dev> <36363.rc172367668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36363#discussion_r172372954
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/i3/wk-switch.nix b/pkgs/applications/window-managers/i3/wk-switch.nix
> @@ -0,0 +1,35 @@
> +{ stdenv, fetchFromGitHub, python2Packages }:
> +
> +let
> +  pkgName = "i3-wk-switch";
> +in
> +python2Packages.buildPythonApplication rec {
> +  name = "${pkgName}-${version}";

Perfect.

From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lesspass-cli: init at 9.0.0
Date: Mon, 29 Jul 2019 06:45:18 +0000
Message-ID: <63753.rc308075153@nixpkgs.nixlore.dev>
In-Reply-To: <63753.r267591275@nixpkgs.nixlore.dev>
References: <63753@nixpkgs.nixlore.dev> <63753.r267591275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63753#discussion_r308075153
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/lesspass/default.nix b/pkgs/tools/security/lesspass/default.nix
> @@ -0,0 +1,38 @@
> +{ stdenv, python3, fetchFromGitHub }:
> +
> +let
> +  inherit (python3.pkgs) buildPythonApplication pytest mock pexpect;
> +in
> +buildPythonApplication rec {
> +  pname = "lesspass";
> +  version = "8.0.1";

9.0.0. was released
* https://github.com/lesspass/lesspass/releases/tag/9.0.0

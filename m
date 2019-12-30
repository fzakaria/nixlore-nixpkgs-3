From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tuir: init at 1.28.03
Date: Mon, 30 Dec 2019 14:33:52 +0000
Message-ID: <75817.rc362000875@nixpkgs.nixlore.dev>
In-Reply-To: <75817.patch.687e31c68880@nixpkgs.nixlore.dev>
References: <75817@nixpkgs.nixlore.dev> <75817.patch.687e31c68880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75817#discussion_r362000875
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/tuir/default.nix b/pkgs/applications/misc/tuir/default.nix
> @@ -0,0 +1,32 @@
> +{ lib, fetchFromGitLab, python3Packages }:
> +
> +with python3Packages;
> +buildPythonApplication rec {
> +  pname = "tuir";
> +  version = "1.28.03";

Fix version to `1.28.3`.

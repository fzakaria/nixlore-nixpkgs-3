From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.rx: init at 1.6.0
Date: Wed, 10 Jan 2018 18:32:22 +0000
Message-ID: <33626.rc160761596@nixpkgs.nixlore.dev>
In-Reply-To: <33626.patch.df43f58dc6a2@nixpkgs.nixlore.dev>
References: <33626@nixpkgs.nixlore.dev> <33626.patch.df43f58dc6a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33626#discussion_r160761596
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rx/default.nix b/pkgs/development/python-modules/rx/default.nix
> @@ -0,0 +1,24 @@
> +{ lib, fetchFromGitHub, buildPythonPackage, nose }:
> +
> +buildPythonPackage rec {
> +  pname = "rx";
> +  name = "${pname}-${version}";

no `name`

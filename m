From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] passh: init at 2020-03-18
Date: Wed, 11 Mar 2020 01:46:07 +0000
Message-ID: <82289.rc390703931@nixpkgs.nixlore.dev>
In-Reply-To: <82289.patch.68775b63f1f1@nixpkgs.nixlore.dev>
References: <82289@nixpkgs.nixlore.dev> <82289.patch.68775b63f1f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82289#discussion_r390703931
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/passh/default.nix b/pkgs/tools/networking/passh/default.nix
> @@ -0,0 +1,26 @@
> +{ stdenv, fetchFromGitHub }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "passh";
> +  version = "2020-03-10";

I asked on IRC, and it appears best practice regarding unversioned packages is to set it to be the date of the last commit, not the date the package is created.

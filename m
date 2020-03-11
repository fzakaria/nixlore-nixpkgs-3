From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] passh: init at 2020-03-18
Date: Wed, 11 Mar 2020 01:52:36 +0000
Message-ID: <82289.rc390705422@nixpkgs.nixlore.dev>
In-Reply-To: <82289.rc390703931@nixpkgs.nixlore.dev>
References: <82289@nixpkgs.nixlore.dev> <82289.rc390703931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82289#discussion_r390705422
X-GitHub-Login: lovesegfault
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

Fixed :)

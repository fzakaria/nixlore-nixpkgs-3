From: "mmlb" <mmlb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.gitstatus: init at 20190506
Date: Thu, 09 May 2019 18:29:43 +0000
Message-ID: <61116.rc282610479@nixpkgs.nixlore.dev>
In-Reply-To: <61116.rc281900105@nixpkgs.nixlore.dev>
References: <61116@nixpkgs.nixlore.dev> <61116.rc281900105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61116#discussion_r282610479
X-GitHub-Login: mmlb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/gitstatus/default.nix b/pkgs/applications/version-management/git-and-tools/gitstatus/default.nix
> @@ -0,0 +1,28 @@
> +{callPackage, stdenv, fetchFromGitHub, ...}:
> +
> +stdenv.mkDerivation rec {
> +  name = "gitstatus-${version}";

fixed

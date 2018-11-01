From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clustergit: init at 2018-04-18
Date: Thu, 01 Nov 2018 08:41:40 +0000
Message-ID: <49457.rc229972076@nixpkgs.nixlore.dev>
In-Reply-To: <49457.patch.d571f6c42499@nixpkgs.nixlore.dev>
References: <49457@nixpkgs.nixlore.dev> <49457.patch.d571f6c42499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49457#discussion_r229972076
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/clustergit/default.nix b/pkgs/tools/misc/clustergit/default.nix
> @@ -0,0 +1,26 @@
> +{ stdenv, fetchFromGitHub }:
> +
> +stdenv.mkDerivation rec {
> +  name = "clustergit-${version}";
> +  version = "2018-04-18";

If this is not a proper release, the version should be unstable-2018-04-18

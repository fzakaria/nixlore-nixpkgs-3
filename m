From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] q: init at 1.7.1
Date: Wed, 31 Jul 2019 20:02:40 +0000
Message-ID: <64785.rc309406096@nixpkgs.nixlore.dev>
In-Reply-To: <64785.rc305726243@nixpkgs.nixlore.dev>
References: <64785@nixpkgs.nixlore.dev> <64785.rc305726243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64785#discussion_r309406096
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/q/default.nix b/pkgs/tools/misc/q/default.nix
> @@ -0,0 +1,35 @@
> +{ stdenvNoCC, fetchFromGitHub, python2 }:
> +
> +stdenvNoCC.mkDerivation rec {
> +  pname = "q";

Considering it is a single letter it is in general hard to find. At least with `q-text-as-data` it's [in line with other distro's](https://repology.org/project/q-text-as-data/versions).

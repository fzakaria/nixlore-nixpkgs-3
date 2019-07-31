From: "Taneb" <Taneb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] q: init at 1.7.1
Date: Wed, 31 Jul 2019 18:49:06 +0000
Message-ID: <64785.rc309377684@nixpkgs.nixlore.dev>
In-Reply-To: <64785.rc305726243@nixpkgs.nixlore.dev>
References: <64785@nixpkgs.nixlore.dev> <64785.rc305726243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64785#discussion_r309377684
X-GitHub-Login: Taneb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/q/default.nix b/pkgs/tools/misc/q/default.nix
> @@ -0,0 +1,35 @@
> +{ stdenvNoCC, fetchFromGitHub, python2 }:
> +
> +stdenvNoCC.mkDerivation rec {
> +  pname = "q";

There is also `t`, added in more recently in 2015.

 I can change the name but I do feel like it would make it harder to find the package: when I first checked if q had already been package I did not check `q-text-as-data` or similar.

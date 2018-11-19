From: "fare" <fare@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update gambit and gerbil to new upstream releases
Date: Mon, 19 Nov 2018 22:05:18 +0000
Message-ID: <50741.rc234799254@nixpkgs.nixlore.dev>
In-Reply-To: <50741.rc234740921@nixpkgs.nixlore.dev>
References: <50741@nixpkgs.nixlore.dev> <50741.rc234740921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50741#discussion_r234799254
X-GitHub-Login: fare
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gerbil/unstable.nix b/pkgs/development/compilers/gerbil/unstable.nix
> @@ -1,13 +1,14 @@
> [...]
> -  SRC = fetchgit {
> -    url = "https://github.com/vyzo/gerbil.git";
> -    rev = "184cb635c82517d5d75d7966dcdf1d25ad863dac";
> -    sha256 = "1ljzbpc36i9zpzfwra5hpfbgzj1dyzzp50h5jf976n8qr9x4l7an";
> +  SRC = fetchFromGitHub {
> +    owner = "vyzo";
> +    repo = "gerbil";
> +    rev = "11819599207c718ed50ac6f22bfa006a6c33ff4b";

In general the revision does not correspond to an exact namable git version.

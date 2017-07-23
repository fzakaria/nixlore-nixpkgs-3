From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] KDE PIM Applications
Date: Sun, 23 Jul 2017 07:22:23 +0000
Message-ID: <27224.rc128912313@nixpkgs.nixlore.dev>
In-Reply-To: <27224.r51637231@nixpkgs.nixlore.dev>
References: <27224@nixpkgs.nixlore.dev> <27224.r51637231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27224#discussion_r128912313
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/kde/srcs.nix b/pkgs/applications/kde/srcs.nix
> @@ -78,7 +78,7 @@
>      version = "17.04.2";
>      src = fetchurl {
>        url = "${mirror}/stable/applications/17.04.2/src/akregator-17.04.2.tar.xz";
> -      sha256 = "0ngpw432pm57p34y4wcvrxlrlmixlgrpqawgn2b73dhvb2m8ypvy";
> +      sha256 = "0r91kjxggds46s0vzygkvjckqiyw5kx0jbb38paniynviqz72zwi";

Why are all the checksums changing if the version isn't?

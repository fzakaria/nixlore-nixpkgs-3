From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] srandrd: init at v0.6.0
Date: Mon, 27 May 2019 10:30:31 +0000
Message-ID: <62106.rc287737740@nixpkgs.nixlore.dev>
In-Reply-To: <62106.rc287704447@nixpkgs.nixlore.dev>
References: <62106@nixpkgs.nixlore.dev> <62106.rc287704447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62106#discussion_r287737740
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/srandrd/default.nix b/pkgs/tools/X11/srandrd/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +, libX11
> +, libXrandr
> +, libXinerama
> +}:
> +
> +stdenv.mkDerivation rec {
> +
> +  pname = "srandrd";

I'm confused, are you claiming the pname attribute isn't needed?

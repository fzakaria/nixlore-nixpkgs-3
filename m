From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libspnav: init at 2.3.0
Date: Wed, 25 Dec 2019 15:34:36 +0000
Message-ID: <75866.rc361322363@nixpkgs.nixlore.dev>
In-Reply-To: <75866.rc361231110@nixpkgs.nixlore.dev>
References: <75866@nixpkgs.nixlore.dev> <75866.rc361231110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75866#discussion_r361322363
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/spacenav-cube-example/default.nix b/pkgs/applications/misc/spacenav-cube-example/default.nix
> @@ -0,0 +1,27 @@
> +{ stdenv, libspnav, libX11, mesa_glu}:
> +
> +stdenv.mkDerivation {
> +  pname = "spacenav-cube-example";

Ah I see, thanks for linking that, sounds reasonable.

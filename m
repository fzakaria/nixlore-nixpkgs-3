From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sway: 0.14.0 -> 0.15.0
Date: Wed, 08 Nov 2017 06:03:53 +0000
Message-ID: <31375.rc149581856@nixpkgs.nixlore.dev>
In-Reply-To: <31375.patch.fe4907c9d0e8@nixpkgs.nixlore.dev>
References: <31375@nixpkgs.nixlore.dev> <31375.patch.fe4907c9d0e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31375#discussion_r149581856
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/sway/default.nix b/pkgs/applications/window-managers/sway/default.nix
> @@ -8,13 +8,13 @@
>  
>  stdenv.mkDerivation rec {
>    name = "sway-${version}";
> -  version = "0.14.0";
> +  version = "0.15.0";

@dywedir You should also update wlc to 0.0.11 in this PR.
> We always depend on the latest version of wlc (master). We ship sway and wlc releases together.
via https://github.com/swaywm/sway/pull/1456#issuecomment-342142666

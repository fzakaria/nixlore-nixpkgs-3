From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] sway: 1.2 -> 1.4, wlroots: 0.8.1 -> 0.10.0
Date: Wed, 22 Jan 2020 20:38:25 +0000
Message-ID: <76787.rc369790111@nixpkgs.nixlore.dev>
In-Reply-To: <76787.patch.4eedf77818f4@nixpkgs.nixlore.dev>
References: <76787@nixpkgs.nixlore.dev> <76787.patch.4eedf77818f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76787#discussion_r369790111
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/cage/default.nix b/pkgs/applications/window-managers/cage/default.nix
> @@ -1,19 +1,25 @@
> [...]
>  , xwayland ? null
>  }:
>  
>  stdenv.mkDerivation rec {
> -  pname = "cage";
> -  version = "0.1.1";
> +  pname = "cage-unstable";
> +  version = "2020-01-18";

I believe the convention is to have the pname stay the same, and change the version to "unstable-yyyy-mm-dd"

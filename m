From: "Tomahna" <Tomahna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bloop: 1.1.1 -> 1.1.2
Date: Sat, 15 Dec 2018 10:49:49 +0000
Message-ID: <52197.rc241945760@nixpkgs.nixlore.dev>
In-Reply-To: <52197.rc241945679@nixpkgs.nixlore.dev>
References: <52197@nixpkgs.nixlore.dev> <52197.rc241945679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52197#discussion_r241945760
X-GitHub-Login: Tomahna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bloop/default.nix b/pkgs/development/tools/build-managers/bloop/default.nix
> @@ -16,12 +16,12 @@ let
> [...]
> -    outputHash     = "0w2gk9ladkzm3mx3qsmjqjakj94g7s4s3xfzl6yny1h4dg1456n6";
> +    outputHash     = "0ki4xh8z31nv42jik998r7gvsxcm0vysx83w0nyvbhi18cah1qh6";
>    };
>  in
>  stdenv.mkDerivation rec {
>    name = "${baseName}-${version}";
> -  nailgunCommit = "6992a3bf";
> +  nailgunCommit = "dc1dd806";

From the official installation script https://github.com/scalacenter/bloop/releases/download/v1.1.2/install.py

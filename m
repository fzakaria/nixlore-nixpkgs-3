From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] restya-board: 0.6 -> 0.6.7
Date: Wed, 04 Dec 2019 15:09:35 +0000
Message-ID: <74888.rc353798959@nixpkgs.nixlore.dev>
In-Reply-To: <74888.patch.1788aebccca0@nixpkgs.nixlore.dev>
References: <74888@nixpkgs.nixlore.dev> <74888.patch.1788aebccca0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74888#discussion_r353798959
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/restya-board/default.nix b/pkgs/servers/web-apps/restya-board/default.nix
> @@ -2,25 +2,25 @@
> [...]
>  
>  stdenv.mkDerivation rec {
> -  pname = "rstya-board";
> -  version = "0.6";
> +  pname = "restya-board";
> +  version = "0.6.7";
>  
>    src = fetchurl {

Please use `fetchFromGitHub`.

See for example https://github.com/NixOS/nixpkgs/pull/74964/files#diff-3791b296f6515d6f0729da67fd1c29b8R7

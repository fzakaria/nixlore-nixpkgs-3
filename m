From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tdlib: init at 2018-03-20
Date: Sat, 25 Aug 2018 09:19:37 +0000
Message-ID: <45359.rc212793891@nixpkgs.nixlore.dev>
In-Reply-To: <45359.patch.464f7b5e79e0@nixpkgs.nixlore.dev>
References: <45359@nixpkgs.nixlore.dev> <45359.patch.464f7b5e79e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45359#discussion_r212793891
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tdlib/default.nix b/pkgs/development/libraries/tdlib/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +stdenv.mkDerivation rec {
> +  version = "2018-03-20";
> +  name = "tdlib-${version}";
> +
> +  src = fetchFromGitHub {
> +    owner = "tdlib";
> +    repo = "td";
> +    rev = "cfe4d9bdcee9305632eb228a46a95407d05b5c7a";

What's the reason for not using a released version?

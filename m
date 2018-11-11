From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tdlib: init at 2018-03-20
Date: Sun, 11 Nov 2018 23:41:22 +0000
Message-ID: <45359.rc232510646@nixpkgs.nixlore.dev>
In-Reply-To: <45359.rc212793891@nixpkgs.nixlore.dev>
References: <45359@nixpkgs.nixlore.dev> <45359.rc212793891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45359#discussion_r232510646
X-GitHub-Login: samueldr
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

Furthermore, they themselves have tagged it as [v1.2.0](https://github.com/tdlib/td/releases/tag/v1.2.0) which probably should be the version instead of the date.

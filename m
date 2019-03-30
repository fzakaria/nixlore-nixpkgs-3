From: "bignaux" <bignaux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lugaru: init at 1.2
Date: Sat, 30 Mar 2019 11:15:15 +0000
Message-ID: <58548.rc270622059@nixpkgs.nixlore.dev>
In-Reply-To: <58548.rc270602799@nixpkgs.nixlore.dev>
References: <58548@nixpkgs.nixlore.dev> <58548.rc270602799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58548#discussion_r270622059
X-GitHub-Login: bignaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/lugaru/default.nix b/pkgs/games/lugaru/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +
> +  pname = "lugaru";
> +  version = "1.2";
> +
> +  src = fetchurl {
> +  	url = "https://gitlab.com/osslugaru/lugaru/-/archive/${version}/lugaru-${version}.tar.bz2";

fixed

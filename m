From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keeperrl: init at alpha28
Date: Wed, 21 Aug 2019 07:49:55 +0000
Message-ID: <67076.rc316041340@nixpkgs.nixlore.dev>
In-Reply-To: <67076.rc315900612@nixpkgs.nixlore.dev>
References: <67076@nixpkgs.nixlore.dev> <67076.rc315900612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67076#discussion_r316041340
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/keeperrl/default.nix b/pkgs/games/keeperrl/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +
> +in stdenv.mkDerivation rec {
> +  name = "${pname}-${version}";
> +  version = "alpha28";
> +
> +  free-src = fetchFromGitHub {
> +    owner = "miki151";
> +    repo = "keeperrl";

there's plenty of expression that do pname, and plenty that don't. I would say it's maintainer's choice

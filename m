From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keeperrl: init at alpha28
Date: Tue, 20 Aug 2019 21:14:46 +0000
Message-ID: <67076.rc315906433@nixpkgs.nixlore.dev>
In-Reply-To: <67076.rc315900612@nixpkgs.nixlore.dev>
References: <67076@nixpkgs.nixlore.dev> <67076.rc315900612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67076#discussion_r315906433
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

personal taste, some like it as an explicit string. I don't really feel strongly either way. (I know im not author, just my 2c :) )

From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libfive: init at 2018-07-01
Date: Sun, 01 Jul 2018 13:55:12 +0000
Message-ID: <42824.rc199350380@nixpkgs.nixlore.dev>
In-Reply-To: <42824.patch.de64c6f296ea@nixpkgs.nixlore.dev>
References: <42824@nixpkgs.nixlore.dev> <42824.patch.de64c6f296ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42824#discussion_r199350380
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libfive/default.nix b/pkgs/development/libraries/libfive/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +stdenv.mkDerivation rec {
> +  name = "libfive-${version}";
> +  version = "755f7fed";
> +
> +  src = fetchFromGitHub {
> +    owner  = "libfive";
> +    repo   = "libfive";
> +    rev    = "${version}";

Then you can put the full git hash here

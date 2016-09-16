From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] czmqpp: init at 1.2.0
Date: Fri, 16 Sep 2016 19:36:48 +0000
Message-ID: <18643.rc79237038@nixpkgs.nixlore.dev>
In-Reply-To: <18643.patch.295bb3adf73c@nixpkgs.nixlore.dev>
References: <18643@nixpkgs.nixlore.dev> <18643.patch.295bb3adf73c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18643#discussion_r79237038
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/czmqpp/default.nix b/pkgs/development/libraries/czmqpp/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  src = fetchurl {
> +    url = "https://github.com/zeromq/czmqpp/archive/v${version}.tar.gz";
> +    sha256 = "0aiyv0vpzi0d9gd5ap77zjkn6mkzi1bq71n26pqb1id7rz1q7naf";
> +  };
> +
> +  meta = with stdenv.lib; {
> +    homepage = "https://github.com/zeromq/czmqpp";
> +    description = "C++ wrapper for czmq. Aims to be minimal, simple and consistent.";

No dot at the end

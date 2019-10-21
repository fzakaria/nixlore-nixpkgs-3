From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.MojoRedis: init at 3.24
Date: Mon, 21 Oct 2019 14:55:57 +0000
Message-ID: <71531.rc337065911@nixpkgs.nixlore.dev>
In-Reply-To: <71531.patch.e662a44119be@nixpkgs.nixlore.dev>
References: <71531@nixpkgs.nixlore.dev> <71531.patch.e662a44119be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71531#discussion_r337065911
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -11541,6 +11541,22 @@ let
> [...]
> +      sha256 = "ca9ca1026bf7d658f23860d54cbc79605e4e5a8b1cc8e7b053b36a218cef566b";
> +    };
> +    propagatedBuildInputs = [ Mojolicious ProtocolRedisFaster ];
> +    meta = {
> +      homepage = "https://github.com/jhthorsen/mojo-redis";
> +      description = "Redis driver based on Mojo::IOLoop";
> +      license = stdenv.lib.licenses.artistic2;
> +      maintainters = [ maintainers.sgo ];

Woops

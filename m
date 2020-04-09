From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.{pyshark,pylxd,nsenter}: init
Date: Thu, 09 Apr 2020 17:07:56 +0000
Message-ID: <84793.rc406350210@nixpkgs.nixlore.dev>
In-Reply-To: <84793.r390976841@nixpkgs.nixlore.dev>
References: <84793@nixpkgs.nixlore.dev> <84793.r390976841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84793#discussion_r406350210
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/argparse/default.nix b/pkgs/development/python-modules/argparse/default.nix
> @@ -0,0 +1,11 @@
> [...]
> +  pname = "argparse";
> +  version = "1.4.0";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1r6nznp64j68ih1k537wms7h57nvppq0szmwsaf99n71bfjqkc32";
> +  };
> +}

this is in the stdlib, it should not be added

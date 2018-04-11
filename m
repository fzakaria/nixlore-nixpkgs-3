From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cysignals init
Date: Wed, 11 Apr 2018 21:30:59 +0000
Message-ID: <38781.rc180904526@nixpkgs.nixlore.dev>
In-Reply-To: <38781.patch.1ea9ea36846b@nixpkgs.nixlore.dev>
References: <38781@nixpkgs.nixlore.dev> <38781.patch.1ea9ea36846b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38781#discussion_r180904526
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cysignals/default.nix b/pkgs/development/python-modules/cysignals/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    sha256 = "003invnixqy1h4lb358vwrxykxzp15csaddkgq3pqqmswnva5908";
> +  };
> +
> +  hardeningDisable = [
> +    "fortify"
> +  ];
> +
> +  # currently fails, probably because of formatting changes in gdb 8.0

If you can, please open an upstream issue about that.

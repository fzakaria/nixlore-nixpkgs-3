From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] added 'An Anarchist FAQ' (AFAQ) package.
Date: Thu, 28 Dec 2017 18:25:44 +0000
Message-ID: <33141.rc158981511@nixpkgs.nixlore.dev>
In-Reply-To: <33141.patch.7bb6261129c6@nixpkgs.nixlore.dev>
References: <33141@nixpkgs.nixlore.dev> <33141.patch.7bb6261129c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33141#discussion_r158981511
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/anarchism/default.nix b/pkgs/misc/anarchism/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  version = "15.0";
> +  src = fetchurl {
> +    url = https://0xacab.org/ju/afaq/repository/master/archive.tar.gz;
> +    sha256 = "b081885152628c67c0f6d9101be17095d84684bc9dd2c7d4e50f5744614883ef";
> +  };
> +
> +  installPhase = ''
> +    mkdir -p $out/share/doc/anarchism/html

Is this really documentation, though?

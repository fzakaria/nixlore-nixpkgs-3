From: "Rakesh4G" <Rakesh4G@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.python-baseconv: init at 1.2.2
Date: Sat, 28 Mar 2020 08:47:59 +0000
Message-ID: <83275.rc399637953@nixpkgs.nixlore.dev>
In-Reply-To: <83275.rc399502140@nixpkgs.nixlore.dev>
References: <83275@nixpkgs.nixlore.dev> <83275.rc399502140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83275#discussion_r399637953
X-GitHub-Login: Rakesh4G
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-baseconv/default.nix b/pkgs/development/python-modules/python-baseconv/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +  pname = "python-baseconv";
> +  version = "1.2.2";
> +
> +  src = fetchPypi {
> +    inherit pname version ;
> +    sha256 = "0539f8bd0464013b05ad62e0a1673f0ac9086c76b43ebf9f833053527cd9931b";
> +  };
> +

Done.

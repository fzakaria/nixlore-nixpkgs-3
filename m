From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] getdp: init at 3.0.4
Date: Mon, 28 Jan 2019 00:14:13 +0000
Message-ID: <49871.rc251261455@nixpkgs.nixlore.dev>
In-Reply-To: <49871.rc251232926@nixpkgs.nixlore.dev>
References: <49871@nixpkgs.nixlore.dev> <49871.rc251232926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49871#discussion_r251261455
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/getdp/default.nix b/pkgs/applications/science/math/getdp/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  name = "getdp-${version}";
> +  version = "3.0.4";
> +  src = fetchurl {
> +    url = "http://getdp.info/src/getdp-${version}-source.tgz";
> +    sha256 = "0v3hg03lzw4hz28hm45hpv0gyydqz0wav7xvb5n0v0jrm47mrspv";
> +  };
> +
> +  buildInputs = [ cmake gfortran blas liblapack openmpi python3 ];

Thanks for the feedback, I adjusted the expression accordingly.

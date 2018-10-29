From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.zstd: init at 1.3.5.1
Date: Mon, 29 Oct 2018 11:19:01 +0000
Message-ID: <49339.rc228885517@nixpkgs.nixlore.dev>
In-Reply-To: <49339.patch.5983aef92915@nixpkgs.nixlore.dev>
References: <49339@nixpkgs.nixlore.dev> <49339.patch.5983aef92915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49339#discussion_r228885517
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/zstd/default.nix b/pkgs/development/python-modules/zstd/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  doCheck = false;
> +
> +  meta = with stdenv.lib; {
> +    description = "Simple python bindings to Yann Collet ZSTD compression library";
> +    homepage = "https://github.com/sergey-dryabzhinsky/python-zstd";
> +    license = [
> +      licenses.bsd2
> +    ];

`license = licenses.bsd2;`

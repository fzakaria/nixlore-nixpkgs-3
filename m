From: "Rakesh4G" <Rakesh4G@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.opentracing: init at 2.2.0
Date: Sat, 31 Aug 2019 07:51:09 +0000
Message-ID: <67760.rc319715539@nixpkgs.nixlore.dev>
In-Reply-To: <67760.rc319560732@nixpkgs.nixlore.dev>
References: <67760@nixpkgs.nixlore.dev> <67760.rc319560732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67760#discussion_r319715539
X-GitHub-Login: Rakesh4G
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/opentracing/default.nix b/pkgs/development/python-modules/opentracing/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +#    make test
> +#  '';
> +
> +  doCheck = false;
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://github.com/opentracing/opentracing-python;
> +    description = "This library is a Python platform API for OpenTracing";

> I would also shorten this, we already know it's a python library

OK, I will update this with my next commit.

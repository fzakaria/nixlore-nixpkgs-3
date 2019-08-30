From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.opentracing: init at 2.2.0
Date: Fri, 30 Aug 2019 12:41:30 +0000
Message-ID: <67760.rc319493737@nixpkgs.nixlore.dev>
In-Reply-To: <67760.patch.fddc35fcdaca@nixpkgs.nixlore.dev>
References: <67760@nixpkgs.nixlore.dev> <67760.patch.fddc35fcdaca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67760#discussion_r319493737
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/opentracing/default.nix b/pkgs/development/python-modules/opentracing/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  version = "2.2.0";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "cfd231ba5c58f90bc277787e62861eb0c6e4af76e42957bec240bbdf71fb7e0e";
> +  };
> +
> +#  preInstall = ''

Why are these comments here?

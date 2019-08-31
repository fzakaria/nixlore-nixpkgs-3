From: "Rakesh4G" <Rakesh4G@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.opentracing: init at 2.2.0
Date: Sat, 31 Aug 2019 07:21:33 +0000
Message-ID: <67760.rc319714760@nixpkgs.nixlore.dev>
In-Reply-To: <67760.rc319493737@nixpkgs.nixlore.dev>
References: <67760@nixpkgs.nixlore.dev> <67760.rc319493737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67760#discussion_r319714760
X-GitHub-Login: Rakesh4G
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

@alexarice I was trying to enable check phase as well. But was facing issues. That was the main reason for keeping the PR in draft.

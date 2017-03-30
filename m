From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python-packages: add flask-openid package and dependencies
Date: Thu, 30 Mar 2017 20:38:20 +0000
Message-ID: <24458.rc109031270@nixpkgs.nixlore.dev>
In-Reply-To: <24458.rc108876724@nixpkgs.nixlore.dev>
References: <24458@nixpkgs.nixlore.dev> <24458.rc108876724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24458#discussion_r109031270
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -8556,6 +8556,25 @@ in {
> [...]
> +      url = "mirror://pypi/p/python-openid/${name}.tar.gz";
> +      sha256 = "1vvhxlghjan01snfdc4k7ykd80vkyjgizwgg9bncnin8rqz1ricj";
> +    };
> +
> +    meta = {
> +      description = "OpenID support for servers and consumers";
> +      homepage = "https://github.com/openid/python-openid";
> +      license = licenses.asl20;

Of all packages I've contributed, this is probably the one I'm least suitable to maintain...

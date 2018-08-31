From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] paperless: add package and service
Date: Fri, 31 Aug 2018 05:37:59 +0000
Message-ID: <44086.rc214248206@nixpkgs.nixlore.dev>
In-Reply-To: <44086.r151263422@nixpkgs.nixlore.dev>
References: <44086@nixpkgs.nixlore.dev> <44086.r151263422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44086#discussion_r214248206
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-flat-responsive/default.nix b/pkgs/development/python-modules/django-flat-responsive/default.nix
> @@ -0,0 +1,19 @@
> [...]
> +  version = "2.0";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0x3439m2bim8r0xldx99ry0fksfyv39k8bffnwpvahf500ksl725";
> +  };
> +
> +  doCheck = false;

Why are the tests disabled? Please include a comment.

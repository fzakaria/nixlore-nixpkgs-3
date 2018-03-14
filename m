From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Spacy
Date: Wed, 14 Mar 2018 19:23:35 +0000
Message-ID: <36899.rc174582465@nixpkgs.nixlore.dev>
In-Reply-To: <36899.rc174562699@nixpkgs.nixlore.dev>
References: <36899@nixpkgs.nixlore.dev> <36899.rc174562699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36899#discussion_r174582465
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/msgpack-numpy/default.nix b/pkgs/development/python-modules/msgpack-numpy/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  ];
> +
> +  propagatedBuildInputs = [
> +   msgpack-python
> +   numpy
> +  ];
> +
> +  doCheck = true;

`doCheck` is set to true by default

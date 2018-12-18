From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] add sepaxml & fints
Date: Tue, 18 Dec 2018 14:29:06 +0000
Message-ID: <52486.rc242557488@nixpkgs.nixlore.dev>
In-Reply-To: <52486.r186094275@nixpkgs.nixlore.dev>
References: <52486@nixpkgs.nixlore.dev> <52486.r186094275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52486#discussion_r242557488
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fints/default.nix b/pkgs/development/python-modules/fints/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  # Tests require extra dependencies
> +  doCheck = false;
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://github.com/raphaelm/python-fints/;
> +    description = "Pure-python FinTS (formerly known as HBCI) implementation";
> +    license = licenses.gpl3;

```suggestion
    license = licenses.lgpl3;
```

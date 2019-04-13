From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sage: 8.6 -> 8.7
Date: Sat, 13 Apr 2019 20:03:02 +0000
Message-ID: <54690.rc275130589@nixpkgs.nixlore.dev>
In-Reply-To: <54690.patch.1f643b9c4915@nixpkgs.nixlore.dev>
References: <54690@nixpkgs.nixlore.dev> <54690.patch.1f643b9c4915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54690#discussion_r275130589
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pplpy/default.nix b/pkgs/development/python-modules/pplpy/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    libmpc
> +    ppl
> +  ];
> +
> +  propagatedBuildInputs = [
> +    cython
> +    cysignals
> +    gmpy2_2_1

```suggestion
    gmpy2
```

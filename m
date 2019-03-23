From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc/python: cleanup examples, references
Date: Sat, 23 Mar 2019 08:16:52 +0000
Message-ID: <58160.rc268386727@nixpkgs.nixlore.dev>
In-Reply-To: <58160.patch.0ccfebf9f26f@nixpkgs.nixlore.dev>
References: <58160@nixpkgs.nixlore.dev> <58160.patch.0ccfebf9f26f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58160#discussion_r268386727
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -349,33 +347,32 @@ and `CFLAGS`.
> [...]
>  
> -    preConfigure = ''
> -      export LDFLAGS="-L${pkgs.fftw.dev}/lib -L${pkgs.fftwFloat.out}/lib -L${pkgs.fftwLongDouble.out}/lib"
> -      export CFLAGS="-I${pkgs.fftw.dev}/include -I${pkgs.fftwFloat.dev}/include -I${pkgs.fftwLongDouble.dev}/include"
> +  preConfigure = ''
> +    export LDFLAGS="-L${pkgs.fftw.dev}/lib -L${pkgs.fftwFloat.out}/lib -L${pkgs.fftwLongDouble.out}/lib"
> +    export CFLAGS="-I${pkgs.fftw.dev}/include -I${pkgs.fftwFloat.dev}/include -I${pkgs.fftwLongDouble.dev}/include"
>      '';

```suggestion
  '';
```

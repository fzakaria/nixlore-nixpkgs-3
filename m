From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sagittarius-scheme: init at 0.9.6
Date: Sun, 04 Aug 2019 12:09:32 +0000
Message-ID: <65853.rc310384312@nixpkgs.nixlore.dev>
In-Reply-To: <65853.rc310367097@nixpkgs.nixlore.dev>
References: <65853@nixpkgs.nixlore.dev> <65853.rc310367097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65853#discussion_r310384312
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/sagittarius-scheme/default.nix b/pkgs/development/compilers/sagittarius-scheme/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +     -  Customisable cipher and hash algorithm.
> +     -  Custom codec mechanism.
> +     -  CL like keyword lambda syntax (taken from Gauche).
> +     -  Constant definition form. (define-constant form).
> +     -  Builtin regular expression
> +     -  mostly works O(n)
> +     -   Replaceable reader
> +    '';

Sorry, I guess what I meant to say is that all lines (including the first) should be indented an additional 2 spaces, like so:
```
    longDescription = ''
      Sagittarius Scheme is a free Scheme implementation supporting
      R6RS/R7RS specification.
      Features:
      -  Builtin CLOS.
      -  Common Lisp like reader macro.
      -  Cryptographic libraries.
      -  Customisable cipher and hash algorithm.
      -  Custom codec mechanism.
      -  CL like keyword lambda syntax (taken from Gauche).
      -  Constant definition form. (define-constant form).
      -  Builtin regular expression
      -  mostly works O(n)
      -  Replaceable reader
    '';
```

Also note how the last entry `Replaceable reader` has an additional space which should not be there.

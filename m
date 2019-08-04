From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sagittarius-scheme: init at 0.9.6
Date: Sun, 04 Aug 2019 01:29:46 +0000
Message-ID: <65853.rc310367166@nixpkgs.nixlore.dev>
In-Reply-To: <65853.patch.8c32ecd1f411@nixpkgs.nixlore.dev>
References: <65853@nixpkgs.nixlore.dev> <65853.patch.8c32ecd1f411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65853#discussion_r310367166
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/sagittarius-scheme/default.nix b/pkgs/development/compilers/sagittarius-scheme/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +     -  Constant definition form. (define-constant form).
> +     -  Builtin regular expression
> +     -  mostly works O(n)
> +     -   Replaceable reader
> +    '';
> +    homepage = https://bitbucket.org/ktakashi/sagittarius-scheme;
> +    license = licenses.bsd2;
> +    platforms = platforms.x86;

After briefly reading the `homepage` it seems `platforms.all` would be more appropriate.

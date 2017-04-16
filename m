From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dale: init at 20170416
Date: Sun, 16 Apr 2017 12:19:49 +0000
Message-ID: <24941.rc111683264@nixpkgs.nixlore.dev>
In-Reply-To: <24941.patch.da9a147b7bf8@nixpkgs.nixlore.dev>
References: <24941@nixpkgs.nixlore.dev> <24941.patch.da9a147b7bf8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24941#discussion_r111683264
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dale/default.nix b/pkgs/development/compilers/dale/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  checkTarget = "tests";
> +
> +  enableParallelBuilding = true;
> +
> +  meta = with stdenv.lib; {
> +    description = "Lisp-flavoured C";
> +    longDescription = "Dale is a system (no GC) programming language that uses S-expressions for syntax and supports syntactic macros";

Nit: please use an indented string for the `longDescription`.

From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Doc clean up
Date: Mon, 19 Nov 2018 16:02:20 +0000
Message-ID: <50674.rc234677304@nixpkgs.nixlore.dev>
In-Reply-To: <50674.patch.9d3108c3aee8@nixpkgs.nixlore.dev>
References: <50674@nixpkgs.nixlore.dev> <50674.patch.9d3108c3aee8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50674#discussion_r234677304
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv.xml b/doc/stdenv.xml
> @@ -422,34 +421,33 @@ let f(h, h + 1, i) = i + h
> [...]
> -      built compiler is itself employed for that task, but when that compiler
> -      won't run (i.e. its build and host platform differ) this is not possible.
> -      Other times, the compiler relies on some other tool, like binutils, that
> -      is always built separately so the dependency is unconditional.
> +      target offset from the new derivation's platforms. These are programs used
> +      at build time that produce code to run with code produced by the depending
> +      package. Most commonly, these are tools used to build the runtime or
> +      standard library taht the currently-being-built compiler will inject into

```suggestion
      standard library that the currently-being-built compiler will inject into
```

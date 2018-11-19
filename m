From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Doc clean up
Date: Mon, 19 Nov 2018 16:05:54 +0000
Message-ID: <50674.rc234678679@nixpkgs.nixlore.dev>
In-Reply-To: <50674.patch.c2e6a4362a5d@nixpkgs.nixlore.dev>
References: <50674@nixpkgs.nixlore.dev> <50674.patch.c2e6a4362a5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50674#discussion_r234678679
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/cross-compilation.xml b/doc/cross-compilation.xml
> @@ -94,11 +94,11 @@
> [...]
> -       for a single platform. The task specifying this single "target platform"
> -       is thus pushed to build time of the compiler. The root cause of this
> -       mistake is often that the compiler (which will be run on the host) and
> -       the the standard library/runtime (which will be run on the target) are
> -       built by a single build process.
> +       for a single platform. The task of specifying this single "target
> +       platform" is thus pushed to build time of the compiler. The root cause of
> +       this that the compiler (which will be run on the host) and the the

```suggestion
       this that the compiler (which will be run on the host) and the
```

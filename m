From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Doc clean up
Date: Mon, 19 Nov 2018 14:22:58 +0000
Message-ID: <50674.rc234635547@nixpkgs.nixlore.dev>
In-Reply-To: <50674.patch.c2e6a4362a5d@nixpkgs.nixlore.dev>
References: <50674@nixpkgs.nixlore.dev> <50674.patch.c2e6a4362a5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50674#discussion_r234635547
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/cross-compilation.xml b/doc/cross-compilation.xml
> @@ -6,17 +6,17 @@
> [...]
> -   cross-compiling.
> +   "Cross-compilation" means compiling a program on one machine for another type
> +   of machine. For example, a typical use of cross-compilation is to compile
> +   programs for embedded devices. These devices often don't have the computing
> +   power and memory to compile their own programs. One might think that
> +   cross-compilation is a fairly niche concern. However, there are significant
> +   advantages to rigorously distinguishing between build-time and run-time
> +   environments! This applies even when one is developing and deploying on the

Why is that?

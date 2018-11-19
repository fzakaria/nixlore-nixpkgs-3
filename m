From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Doc clean up
Date: Mon, 19 Nov 2018 14:32:56 +0000
Message-ID: <50674.rc234639639@nixpkgs.nixlore.dev>
In-Reply-To: <50674.patch.c2e6a4362a5d@nixpkgs.nixlore.dev>
References: <50674@nixpkgs.nixlore.dev> <50674.patch.c2e6a4362a5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50674#discussion_r234639639
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/cross-compilation.xml b/doc/cross-compilation.xml
> @@ -271,23 +273,23 @@
> [...]
> -    run-time and build-time package sets with <varname>callPackage</varname>,
> -    and then <varname>mkDerivation</varname> for each of four attributes pulls
> -    the right derivation out. This splicing can be skipped when not cross
> -    compiling as the package sets are the same, but is a bit slow for cross
> -    compiling. Because of this, a best-of-both-worlds solution is in the works
> -    with no splicing or explicit access of <varname>buildPackages</varname>
> -    needed. For now, feel free to use either method.
> +    How does this work in practice? Nixpkgs is now structured so that build-time

As a reference manual, it should describe the current situation and the current best practice. The current situation includes any technical debt, but it should be phrased as such and not like a change log.

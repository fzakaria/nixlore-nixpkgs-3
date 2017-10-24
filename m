From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] documentation: cross-compilation - partial rewrite
Date: Tue, 24 Oct 2017 19:26:40 +0000
Message-ID: <29418.rc146667271@nixpkgs.nixlore.dev>
In-Reply-To: <29418.patch.467d22c15b58@nixpkgs.nixlore.dev>
References: <29418@nixpkgs.nixlore.dev> <29418.patch.467d22c15b58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29418#discussion_r146667271
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/cross-compilation.xml b/doc/cross-compilation.xml
> @@ -52,30 +52,33 @@
> [...]
>          <listitem>
>            <para>
> -            The "target platform" is black sheep.
> -            The other two intrinsically apply to all compiled software—or any build process with a notion of "build-time" followed by "run-time".
> -            The target platform only applies to programming tools, and even then only is a good for for some of them.
> -            Briefly, GCC, Binutils, GHC, and certain other tools are written in such a way such that a single build can only compile code for a single platform.
> -            Thus, when building them, one must think ahead about which platforms they wish to use the tool to produce machine code for, and build binaries for each.
> +            The "target platform" attribute is harder to understand.

It's not that its just hard to understand, but actually a flawed concept. It's hard to understand because it's bad, but not yet avoidable.

From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] documentation: cross-compilation - partial rewrite
Date: Wed, 25 Oct 2017 17:23:41 +0000
Message-ID: <29418.rc146927796@nixpkgs.nixlore.dev>
In-Reply-To: <29418.patch.467d22c15b58@nixpkgs.nixlore.dev>
References: <29418@nixpkgs.nixlore.dev> <29418.patch.467d22c15b58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29418#discussion_r146927796
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/cross-compilation.xml b/doc/cross-compilation.xml
> @@ -155,14 +157,21 @@
> [...]
> +    </para>
> +    <para>
> +      A build time dependency, however, implies a shift in platforms between the depending package and the depended-on package.
> +      The meaning of a build time dependency is that to build the depending package we need to be able to run the depended-on's package.
> +      The depending package's build platform is therefore equal to the depended-on package's host platform.
> +      Analogously, the depending package's host platform is equal to the depended-on package's target platform.
> +
> +      In this manner, given the 3 platforms for one package, we can determine the three platforms for all its transitive build time dependencies.

I like the way that blank line snuck in :), maybe this should be its own pargraph?

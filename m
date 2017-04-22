From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Cross lib foundation
Date: Sat, 22 Apr 2017 07:20:21 +0000
Message-ID: <25099.rc112804566@nixpkgs.nixlore.dev>
In-Reply-To: <25099.rc112788844@nixpkgs.nixlore.dev>
References: <25099@nixpkgs.nixlore.dev> <25099.rc112788844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25099#discussion_r112804566
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/cross-compilation.xml b/doc/cross-compilation.xml
> @@ -167,6 +167,11 @@
>        Because of this, a best-of-both-worlds solution is in the works with no splicing or explicit access of <varname>buildPackages</varname> needed.
>        For now, feel free to use either method.
>      </para>
> +    <note><para>
> +      There is also a "backlink" <varname>__targetPackages</varname>, yielding a package set which whose <varname>buildPackages</varname> is the current package set.

Yeah should just be "whose".

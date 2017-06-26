From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Make cross compilation elegant
Date: Mon, 26 Jun 2017 17:36:34 +0000
Message-ID: <26805.rc124071932@nixpkgs.nixlore.dev>
In-Reply-To: <26805.patch.8a434b625dc0@nixpkgs.nixlore.dev>
References: <26805@nixpkgs.nixlore.dev> <26805.patch.8a434b625dc0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26805#discussion_r124071932
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/cross-compilation.xml b/doc/cross-compilation.xml
> @@ -181,7 +181,7 @@
>        How does this work in practice? Nixpkgs is now structured so that build-time dependencies are taken from <varname>buildPackages</varname>, whereas run-time dependencies are taken from the top level attribute set.
>        For example, <varname>buildPackages.gcc</varname> should be used at build time, while <varname>gcc</varname> should be used at run time.
>        Now, for most of Nixpkgs's history, there was no <varname>buildPackages</varname>, and most packages have not been refactored to use it explicitly.
> -      Instead, one can use the four attributes used for specifying dependencies as documented in <xref linkend="ssec-stdenv-attributes"/>.
> +      Instead, one can use the five attributes used for specifying dependencies as documented in <xref linkend="ssec-stdenv-dependencies"/>.

I'd just remove the count (four or five), since it creates maintenance work for no added value, since people can just click on the link.

From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Make cross compilation elegant
Date: Tue, 18 Jul 2017 00:14:31 +0000
Message-ID: <26805.rc127857455@nixpkgs.nixlore.dev>
In-Reply-To: <26805.patch.edfe42f3bab5@nixpkgs.nixlore.dev>
References: <26805@nixpkgs.nixlore.dev> <26805.patch.edfe42f3bab5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26805#discussion_r127857455
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv.xml b/doc/stdenv.xml
> @@ -179,68 +179,180 @@ genericBuild
> [...]
> +  <varname>mkDerivation</varname>, however, takes a few attributes intended to, between them, include all the dependencies of a package.
> +  This is done both for structure and consistency, but also so that certain other setup can take place.
> +  For example, certain dependencies need their bin directories added to the <envar>PATH</envar>.
> +  That is built-in, but other setup is done via a pluggable mechanism that works in conjunction with these dependency attributes.
> +  See <xref linkend="ssec-setup-hooks"/> for details.
> +</para>
> +<para>
> +  The dependencies can be broken down along two axes: the dependencies platforms relative to the new derivation's, and whether the dependencies are propagated.

> the dependencies platforms relative to the new derivation's

At least one apostrophe is missing and possibly one is too much, I don't get that sentence..

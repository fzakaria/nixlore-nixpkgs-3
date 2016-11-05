From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] module system: type merging for enum, nullOr and listOf
Date: Sat, 05 Nov 2016 20:37:51 +0000
Message-ID: <18380.rc86672809@nixpkgs.nixlore.dev>
In-Reply-To: <18380.patch.10bc213de092@nixpkgs.nixlore.dev>
References: <18380@nixpkgs.nixlore.dev> <18380.patch.10bc213de092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18380#discussion_r86672809
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/option-declarations.xml b/nixos/doc/manual/development/option-declarations.xml
> @@ -65,4 +65,91 @@ options = {
> [...]
> 
> +<section xml:id="sec-option-declarations-eot"><title>Extensible Option
> +    Types</title>
> +
> +  <para>Extensible option types is a feature that allow to extend certain types
> +    declaration through multiple module files.
> +    This feature only work with a restricted set of types, namely
> +    <literal>enum</literal> and its composed forms.</para>

nit: namely _enum_ and _submodules_ and any composed forms of them.

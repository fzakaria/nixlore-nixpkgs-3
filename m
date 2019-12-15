From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Module system improvements for NixOS as a submodule
Date: Sun, 15 Dec 2019 14:34:10 +0000
Message-ID: <75031.rc357982840@nixpkgs.nixlore.dev>
In-Reply-To: <75031.patch.eec83d41e3e7@nixpkgs.nixlore.dev>
References: <75031@nixpkgs.nixlore.dev> <75031.patch.eec83d41e3e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75031#discussion_r357982840
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/option-types.xml b/nixos/doc/manual/development/option-types.xml
> @@ -259,12 +259,39 @@
> [...]
>     </varlistentry>
> +   <varlistentry>
> +     <term>
> +       <varname>types.fullSubmodule</varname> { <replaceable>modules</replaceable> ? [], <replaceable>specialArgs</replaceable> ? {}, <replaceable>configDefault</replaceable> ? false }
> +     </term>
> +     <listitem>
> +       <para>
> +         Like <varname>types.submodule</varname>, but more flexible and without as much magic. It has arguments

```suggestion
         Like <varname>types.submodule</varname>, but more flexible and with better defaults. It has parameters
```

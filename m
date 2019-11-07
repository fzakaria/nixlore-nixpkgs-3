From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib/types: Introduce lazyAttrsOf
Date: Thu, 07 Nov 2019 12:51:36 +0000
Message-ID: <70138.rc343633145@nixpkgs.nixlore.dev>
In-Reply-To: <70138.patch.b48717d1eb9d@nixpkgs.nixlore.dev>
References: <70138@nixpkgs.nixlore.dev> <70138.patch.b48717d1eb9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70138#discussion_r343633145
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/option-types.xml b/nixos/doc/manual/development/option-types.xml
> @@ -298,6 +298,31 @@
> [...]
> +    <term>
> +     <varname>types.lazyAttrsOf</varname> <replaceable>t</replaceable>
> +    </term>
> +    <listitem>
> +     <para>
> +      An attribute set of where all the values are of
> +      <replaceable>t</replaceable> type. Multiple definitions result in the
> +      joined attribute set. This is the lazy version of <varname>types.attrsOf

```suggestion
      merged attribute set where duplicate attributes are merged according to <replaceable>t</replaceable>. This is a lazy version of <varname>types.attrsOf
```

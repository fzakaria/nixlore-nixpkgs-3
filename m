From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] lib/types: add signed/unsigned integer types
Date: Sun, 22 Oct 2017 11:38:59 +0000
Message-ID: <27965.rc146128939@nixpkgs.nixlore.dev>
In-Reply-To: <27965.patch.4bc58bdbd0cc@nixpkgs.nixlore.dev>
References: <27965@nixpkgs.nixlore.dev> <27965.patch.4bc58bdbd0cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27965#discussion_r146128939
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/option-types.xml b/nixos/doc/manual/development/option-types.xml
> @@ -23,30 +23,74 @@
> [...]
> -      <replaceable>min</replaceable>
> -      <replaceable>max</replaceable>
> +      <varname>types.ints.unsigned</varname>
>      </term>
> -    <listitem><para>An integer between <replaceable>min</replaceable>
> -        and <replaceable>max</replaceable> (both inclusive).
> -        Useful for e.g. port ranges.
> +    <listitem><para>An unsigned integer (that is ≥ 0).

Hmm... I'm not sure we should put unicode here, given these docs are sometimes read on TTY8.

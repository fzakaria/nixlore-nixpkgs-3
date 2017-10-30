From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] lib/types: add signed/unsigned integer types
Date: Mon, 30 Oct 2017 19:30:24 +0000
Message-ID: <27965.rc147810129@nixpkgs.nixlore.dev>
In-Reply-To: <27965.rc146128939@nixpkgs.nixlore.dev>
References: <27965@nixpkgs.nixlore.dev> <27965.rc146128939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27965#discussion_r147810129
X-GitHub-Login: Profpatsch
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

Doesn’t seem to be a problem for these:
![screenshot](https://user-images.githubusercontent.com/3153638/32191363-1bb660ac-bdb1-11e7-9ca6-4b5a8e682388.png)

Do you refer to the installation-manual tty? Is that not in UTF-8?

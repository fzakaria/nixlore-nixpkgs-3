From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Make cross compilation elegant
Date: Sat, 30 Dec 2017 04:46:11 +0000
Message-ID: <26805.rc159116805@nixpkgs.nixlore.dev>
In-Reply-To: <26805.patch.edfe42f3bab5@nixpkgs.nixlore.dev>
References: <26805@nixpkgs.nixlore.dev> <26805.patch.edfe42f3bab5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26805#discussion_r159116805
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv.xml b/doc/stdenv.xml
> @@ -179,68 +179,285 @@ genericBuild
> [...]
> +    <listitem>
> +      <para>
> +      The type of dependency is determined sum-like fold of the offsets assigned to each edge of the path
> +      </para>
> +    </listitem>
> +    <listitem>
> +      <para>
> +      The path is only included if the subpaths sharing the starting point never go out of bounds (<literal>&lt; -2</literal>, <literal>&gt; 1</literal>).

I'll admit I don't really understand either of these explanations. What do you mean by "subpaths sharing the starting point"?

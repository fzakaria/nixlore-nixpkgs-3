From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Make cross compilation elegant
Date: Sun, 31 Dec 2017 02:25:58 +0000
Message-ID: <26805.rc159132619@nixpkgs.nixlore.dev>
In-Reply-To: <26805.rc159116805@nixpkgs.nixlore.dev>
References: <26805@nixpkgs.nixlore.dev> <26805.rc159116805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26805#discussion_r159132619
X-GitHub-Login: Ericson2314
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

Rewrote completely; should be clearer. It doesn't even attempt to be complete description now as only the formal part can really do that.

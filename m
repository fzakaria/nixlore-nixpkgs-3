From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] module system: type merging for enum, nullOr and listOf
Date: Sat, 05 Nov 2016 20:42:52 +0000
Message-ID: <18380.rc86672898@nixpkgs.nixlore.dev>
In-Reply-To: <18380.patch.10bc213de092@nixpkgs.nixlore.dev>
References: <18380@nixpkgs.nixlore.dev> <18380.patch.10bc213de092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18380#discussion_r86672898
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/option-types.xml b/nixos/doc/manual/development/option-types.xml
> @@ -388,6 +399,53 @@ code before creating a new type.</para>
> [...]
> +          <listitem><para>Holds the type parameter for composed types.</para>
> +          </listitem>
> +        </varlistentry>
> +        <varlistentry>
> +          <term><varname>payload</varname></term>
> +          <listitem><para>Holds the value parameter for value types.
> +              The only type in the library that has a
> +              <literal>payload</literal> is the <literal>enum</literal>

nit: not the only type.

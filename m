From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/modules: add mkUnset, mkOverrideUnset
Date: Mon, 01 Jul 2019 22:02:23 +0000
Message-ID: <63553.rc299234075@nixpkgs.nixlore.dev>
In-Reply-To: <63553.patch.8eef91260fec@nixpkgs.nixlore.dev>
References: <63553@nixpkgs.nixlore.dev> <63553.patch.8eef91260fec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63553#discussion_r299234075
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-1909.xml b/nixos/doc/manual/release-notes/rl-1909.xml
> @@ -297,6 +297,11 @@
>       <literal>phd</literal> service have been removed from nixpkgs due to lack of maintainer.
>      </para>
>     </listitem>
> +   <listitem>
> +    <para>
> +     The <literal>mkOverrideUnset</literal> function and <literal>mkUnset</literal> constant have been added to <literal>lib</literal>.

In `option-def.xml` the `mkOverrideUnset` and `mkUnset` names were inside `varname` elements. Might be nice to continue that here?

From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Tidy up the Coq package sets
Date: Mon, 18 Dec 2017 10:03:48 +0000
Message-ID: <32737.rc157441848@nixpkgs.nixlore.dev>
In-Reply-To: <32737.patch.5642f4ac6fad@nixpkgs.nixlore.dev>
References: <32737@nixpkgs.nixlore.dev> <32737.patch.5642f4ac6fad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32737#discussion_r157441848
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/coq.xml b/doc/languages-frameworks/coq.xml
> @@ -11,31 +11,53 @@
> [...]
>    </para>
>    <para>
>      Here is a simple package example. It is a pure Coq library, thus it
> -    only depends on Coq. Its <literal>makefile</literal> has been
> -    generated using <literal>coq_makefile</literal> so we only have to
> +    depends on Coq. It builds on the Mathematical Components library, thus it
> +    also takes <literal>mathcomp</literal> as <literal>buildInputs</literal>.
> +    Its <literal>makefile</literal> has been generated using

Use a capital M here, especially since it is a literal.

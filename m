From: "ankhers" <ankhers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] erlang: refactor: build packages per Erlang/OTP version.
Date: Mon, 19 Jun 2017 14:35:55 +0000
Message-ID: <26668.rc122724615@nixpkgs.nixlore.dev>
In-Reply-To: <26668.patch.505508a813d7@nixpkgs.nixlore.dev>
References: <26668@nixpkgs.nixlore.dev> <26668.patch.505508a813d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26668#discussion_r122724615
X-GitHub-Login: ankhers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/beam.xml b/doc/languages-frameworks/beam.xml
> @@ -264,18 +344,18 @@ let
> [...]
>  in
>   drv
>      </programlisting>
>      <section xml:id="building-in-a-shell">
> -    <title>Building in a shell</title>
> +    <title>Building in a shell (for mix projects)</title>
>      <para>
>        We can leveral the support of the Derivation, regardless of

I think this is meant to say "We can leverage the support..."?

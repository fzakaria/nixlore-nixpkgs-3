From: "gleber" <gleber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] erlang: refactor: build packages per Erlang/OTP version.
Date: Mon, 19 Jun 2017 17:55:58 +0000
Message-ID: <26668.rc122778437@nixpkgs.nixlore.dev>
In-Reply-To: <26668.rc122724615@nixpkgs.nixlore.dev>
References: <26668@nixpkgs.nixlore.dev> <26668.rc122724615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26668#discussion_r122778437
X-GitHub-Login: gleber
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

Done

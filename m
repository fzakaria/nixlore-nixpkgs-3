From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Nixpkgs documentation additions for 19.03
Date: Sun, 27 Jan 2019 11:36:02 +0000
Message-ID: <54659.rc251232035@nixpkgs.nixlore.dev>
In-Reply-To: <54659.patch.a376d624410b@nixpkgs.nixlore.dev>
References: <54659@nixpkgs.nixlore.dev> <54659.patch.a376d624410b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54659#discussion_r251232035
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/functions/trivial-builders.xml b/doc/functions/trivial-builders.xml
> @@ -0,0 +1,84 @@
> [...]
> +    <literal>runCommand</literal>
> +   </term>
> +   <listitem>
> +     <para>
> +       This takes three arguments, <literal>name</literal>,
> +       <literal>env</literal>, and <literal>buildCommand</literal>.
> +       <literal>name</literal> is just the name that Nix will use to
> +       refer to the derivation. <literal>env</literal> is an attribute

the name that Nix will append to the store path.

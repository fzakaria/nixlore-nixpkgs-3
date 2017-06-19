From: "ankhers" <ankhers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] erlang: refactor: build packages per Erlang/OTP version.
Date: Mon, 19 Jun 2017 14:29:31 +0000
Message-ID: <26668.rc122722745@nixpkgs.nixlore.dev>
In-Reply-To: <26668.patch.505508a813d7@nixpkgs.nixlore.dev>
References: <26668@nixpkgs.nixlore.dev> <26668.patch.505508a813d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26668#discussion_r122722745
X-GitHub-Login: ankhers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/beam.xml b/doc/languages-frameworks/beam.xml
> @@ -2,36 +2,85 @@
> [...]
> -  <title>Beam Languages (Erlang &amp; Elixir)</title>
> +  <title>Beam Languages (Erlang, Elixir &amp; LFE)</title>
>    <section xml:id="beam-introduction">
>      <title>Introduction</title>
>      <para>
>        In this document and related Nix expressions we use the term
> -      <emphasis>Beam</emphasis> to describe the environment. Beam is
> +      <emphasis>Beam</emphasis> to describe the environment. BEAM is

We should probably change all `Beam` instances to `BEAM` if we are going to change a couple of them.

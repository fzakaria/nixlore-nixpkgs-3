From: "ankhers" <ankhers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] erlang: refactor: build packages per Erlang/OTP version.
Date: Mon, 19 Jun 2017 14:32:17 +0000
Message-ID: <26668.rc122723542@nixpkgs.nixlore.dev>
In-Reply-To: <26668.patch.505508a813d7@nixpkgs.nixlore.dev>
References: <26668@nixpkgs.nixlore.dev> <26668.patch.505508a813d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26668#discussion_r122723542
X-GitHub-Login: ankhers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/beam.xml b/doc/languages-frameworks/beam.xml
> @@ -87,10 +137,11 @@ $ nix-env -f &quot;&lt;nixpkgs&gt;&quot; -iA beamPackages.ibrowse
>      <section xml:id="rebar3-packages">
>        <title>Rebar3 Packages</title>
>        <para>
> -        There is a Nix functional called
> -        <literal>buildRebar3</literal>. We use this function to make a
> -        derivation that understands how to build the rebar3 project. For
> -        example, the epression we use to build the <link
> +        There is a Nix functional called <literal>buildRebar3</literal> (defined

I think this should be "There is a Nix function called..."

From: "ankhers" <ankhers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] erlang: refactor: build packages per Erlang/OTP version.
Date: Mon, 19 Jun 2017 14:31:10 +0000
Message-ID: <26668.rc122723206@nixpkgs.nixlore.dev>
In-Reply-To: <26668.patch.505508a813d7@nixpkgs.nixlore.dev>
References: <26668@nixpkgs.nixlore.dev> <26668.patch.505508a813d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26668#discussion_r122723206
X-GitHub-Login: ankhers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/beam.xml b/doc/languages-frameworks/beam.xml
> @@ -2,36 +2,85 @@
> [...]
> +      <literal>beam.interpreters</literal> have their versions with ODBC and/or
> +      Java enabled. For example there's
> +      <literal>beam.interpreters.erlangR19_odbc_javac</literal> which
> +      corresponds to <literal>beam.interpreters.erlangR19</literal>.
> +    </para>
> +    <para>
> +      We also provide <literal>beam.packages.erlang.callPackage</literal>, which
> +      simplifies writng Beam package definitions, by injecting all packages from

Minor typo "writng".

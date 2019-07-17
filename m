From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] docs: update docs for postgresql plugins
Date: Wed, 17 Jul 2019 03:49:11 +0000
Message-ID: <64899.rc304210074@nixpkgs.nixlore.dev>
In-Reply-To: <64899.patch.205e802fd2f9@nixpkgs.nixlore.dev>
References: <64899@nixpkgs.nixlore.dev> <64899.patch.205e802fd2f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64899#discussion_r304210074
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.xml b/nixos/modules/services/databases/postgresql.xml
> @@ -74,4 +74,70 @@ Type "help" for help.
> [...]
>   </section>
> + <section xml:id="module-services-postgres-plugins">
> +  <title>Plugins</title>
> +
> +  <para>
> +   Plugins collection for each Postgresql version can be accessed with
> +   <literal>.pkgs</literal>. For example, for
> +   <literal>pkgs.postgresql_11</literal> package it's plugin collection is

```suggestion
   <literal>pkgs.postgresql_11</literal> package, its plugin collection is
```

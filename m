From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update docs for Nginx + ACME. Closes #20698.
Date: Thu, 22 Dec 2016 01:17:02 +0000
Message-ID: <21320.rc93551525@nixpkgs.nixlore.dev>
In-Reply-To: <21320.patch.bfdc4c273460@nixpkgs.nixlore.dev>
References: <21320@nixpkgs.nixlore.dev> <21320.patch.bfdc4c273460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21320#discussion_r93551525
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme.xml b/nixos/modules/security/acme.xml
> @@ -67,52 +67,30 @@ options for the <literal>security.acme</literal> module.</para>
> [...]
>  <section><title>Using ACME certificates in Nginx</title>
> -<para>In practice ACME is mostly used for retrieval and renewal of
> -  certificates that will be used in a webserver like Nginx. A configuration for
> -  Nginx that uses the certificates from ACME for
> -  <literal>foo.example.com</literal> will look similar to:
> +<para>NixOS supports fetching ACME certificates for you by setting
> +<literal>enableACME = true;</literal> in a virtualHost config. We
> +first create self-signed pleaceholder certificates in place of the

`pleaceholder` -> `placeholder`

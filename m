From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update docs for Nginx + ACME. Closes #20698.
Date: Thu, 22 Dec 2016 11:34:31 +0000
Message-ID: <21320.rc93608613@nixpkgs.nixlore.dev>
In-Reply-To: <21320.rc93551611@nixpkgs.nixlore.dev>
References: <21320@nixpkgs.nixlore.dev> <21320.rc93551611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21320#discussion_r93608613
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme.xml b/nixos/modules/security/acme.xml
> @@ -67,52 +67,30 @@ options for the <literal>security.acme</literal> module.</para>
> [...]
> -  the certificates to actually start. For this reason the ACME module
> -  automatically generates self-signed certificates that will be used by Nginx to
> -  start. After that Nginx is used by ACME to retrieve the actual ACME
> -  certificates. <literal>security.acme.preliminarySelfsigned</literal> can be
> -  used to control whether to generate the self-signed certificates.
> -</para>
> +<para>At the moment you still have to restart Nginx after the ACME
> +certs arrive.</para>

We have that and it's not always working but I don't know why (see #20947).

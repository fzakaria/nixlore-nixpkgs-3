From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/acme: update documentation
Date: Thu, 30 Apr 2020 09:58:19 +0000
Message-ID: <86347.rc417894991@nixpkgs.nixlore.dev>
In-Reply-To: <86347.patch.c9f6e5f161f6@nixpkgs.nixlore.dev>
References: <86347@nixpkgs.nixlore.dev> <86347.patch.c9f6e5f161f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86347#discussion_r417894991
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme.xml b/nixos/modules/security/acme.xml
> @@ -10,88 +10,238 @@
> [...]
> +   Using ACME certificates with Apache virtual hosts is identical
> +   to using them with Nginx. The attribute names are all the same, just replace
> +   "nginx" with "httpd" where appropriate.
>    </para>
>   </section>
>   <section xml:id="module-security-acme-configuring">
> -  <title>Configuring</title>
> +  <title>Manual configuration of HTTP-01 validation</title>

When do we need the manual way?

Doesn't the module system provide a much more convenient way to do this?

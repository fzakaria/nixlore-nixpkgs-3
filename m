From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/acme: update documentation
Date: Thu, 30 Apr 2020 09:49:49 +0000
Message-ID: <86347.rc417890259@nixpkgs.nixlore.dev>
In-Reply-To: <86347.patch.c9f6e5f161f6@nixpkgs.nixlore.dev>
References: <86347@nixpkgs.nixlore.dev> <86347.patch.c9f6e5f161f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86347#discussion_r417890259
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme.xml b/nixos/modules/security/acme.xml
> @@ -10,88 +10,238 @@
> [...]
> +   Let's Encrypt. You can set this for all certs with
> +   <literal><xref linkend="opt-security.acme.email" /></literal>
> +   and/or on a per-cert basis with
> +   <literal><xref linkend="opt-security.acme.certs._name_.email" /></literal>.
> +   This address is only used for registration and renewal reminders,
> +   and cannot be used to administer the certificates in any way.
> +  </para>
> +

We should add a note here explaining `security.acme.server` too.

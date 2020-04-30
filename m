From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/acme: update documentation
Date: Thu, 30 Apr 2020 09:58:59 +0000
Message-ID: <86347.rc417895409@nixpkgs.nixlore.dev>
In-Reply-To: <86347.patch.c9f6e5f161f6@nixpkgs.nixlore.dev>
References: <86347@nixpkgs.nixlore.dev> <86347.patch.c9f6e5f161f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86347#discussion_r417895409
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme.xml b/nixos/modules/security/acme.xml
> @@ -10,88 +10,238 @@
> [...]
> -   NixOS supports fetching ACME certificates for you by setting
> -   <literal><link linkend="opt-services.nginx.virtualHosts._name_.enableACME">enableACME</link>
> -   = true;</literal> in a virtualHost config. We first create self-signed
> -   placeholder certificates in place of the real ACME certs. The placeholder
> -   certs are overwritten when the ACME certs arrive. For
> -   <literal>foo.example.com</literal> the config would look like.
> +   This is useful if you want to generate a wildcard certificate, since
> +   Let's Encrypt will only hand out wildcard certs over DNS validation.

```suggestion
   ACME servers will only hand out wildcard certs over DNS validation.
```

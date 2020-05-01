From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/acme: update documentation
Date: Fri, 01 May 2020 19:34:50 +0000
Message-ID: <86347.rc418702164@nixpkgs.nixlore.dev>
In-Reply-To: <86347.patch.c9f6e5f161f6@nixpkgs.nixlore.dev>
References: <86347@nixpkgs.nixlore.dev> <86347.patch.c9f6e5f161f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86347#discussion_r418702164
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme.xml b/nixos/modules/security/acme.xml
> @@ -6,92 +6,249 @@
> [...]
> +  renewal using the ACME protocol. Any provider can be used, but by default
> +  NixOS uses Let's Encrypt. The alternative ACME client <literal>lego</literal>
> +  is used under the hood.
> + </para>
> + <para>
> +  Automatic cert validation and configuration for Apache and Nginx virtual
> +  hosts is included in NixOS, however if you would like to generate a wildcard
> +  cert or you are not using a web server you will have to configure DNS

```suggestion
  cert or you are not using a web server you will have to use a DNS
```
Style nitpick, feel free to ignore if you don't like it.

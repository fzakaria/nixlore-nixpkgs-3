From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/acme: update documentation
Date: Fri, 01 May 2020 19:28:10 +0000
Message-ID: <86347.rc418699544@nixpkgs.nixlore.dev>
In-Reply-To: <86347.patch.c9f6e5f161f6@nixpkgs.nixlore.dev>
References: <86347@nixpkgs.nixlore.dev> <86347.patch.c9f6e5f161f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86347#discussion_r418699544
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme.xml b/nixos/modules/security/acme.xml
> @@ -6,92 +6,249 @@
> [...]
> +   Alternatively, you can use a different ACME server by changing the
> +   <literal><xref linkend="opt-security.acme.server" /></literal> option
> +   to a provider of your choosing, or just change the server for one cert with
> +   <literal><xref linkend="opt-security.acme.certs._name_.server" /></literal>.
> +  </para>
> +
> +  <para>
> +   You will need an HTTP server or DNS server for verification. For HTTP,

```suggestion
   You will need an HTTP or DNS server to perform the verification. For an HTTP verification,
```

Style nitpick, feel free to ignore if you don't like it.

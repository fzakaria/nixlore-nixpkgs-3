From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/acme: update documentation
Date: Fri, 01 May 2020 19:29:42 +0000
Message-ID: <86347.rc418700165@nixpkgs.nixlore.dev>
In-Reply-To: <86347.patch.c9f6e5f161f6@nixpkgs.nixlore.dev>
References: <86347@nixpkgs.nixlore.dev> <86347.patch.c9f6e5f161f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86347#discussion_r418700165
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme.xml b/nixos/modules/security/acme.xml
> @@ -6,92 +6,249 @@
> [...]
> +  </para>
> +
> +  <para>
> +   You will need an HTTP server or DNS server for verification. For HTTP,
> +   the server must have a webroot defined that can serve
>     <filename>.well-known/acme-challenge</filename>. This directory must be
> -   writeable by the user that will run the ACME client.
> +   writeable by the user that will run the ACME client. For DNS, you must

```suggestion
   writeable by the user that will run the ACME client. For a DNS verification, you must
```
Style nitpick, feel free to ignore if you don't like it.

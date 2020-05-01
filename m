From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/acme: update documentation
Date: Fri, 01 May 2020 19:40:13 +0000
Message-ID: <86347.rc418704287@nixpkgs.nixlore.dev>
In-Reply-To: <86347.rc417894991@nixpkgs.nixlore.dev>
References: <86347@nixpkgs.nixlore.dev> <86347.rc417894991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86347#discussion_r418704287
X-GitHub-Login: picnoir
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

I like this section. It's always good to show as many example setup as possible. It's in a different section clearly stating this is a manual conf. I think this is fine!

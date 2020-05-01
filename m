From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/acme: update documentation
Date: Fri, 01 May 2020 17:24:06 +0000
Message-ID: <86347.rc418644176@nixpkgs.nixlore.dev>
In-Reply-To: <86347.rc417894991@nixpkgs.nixlore.dev>
References: <86347@nixpkgs.nixlore.dev> <86347.rc417894991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86347#discussion_r418644176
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

I'm mostly worried about people just quickly skimming over this, and thinking "OMG, is this complicated".  But as the easy setup is just on the same page, it should be fine. :thinking:

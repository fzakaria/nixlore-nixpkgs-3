From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ACME: default to Let's Encrypt's staging CA.
Date: Thu, 02 Nov 2017 09:41:57 +0000
Message-ID: <31122.rc148481216@nixpkgs.nixlore.dev>
In-Reply-To: <31122.patch.4c5b9f442ce9@nixpkgs.nixlore.dev>
References: <31122@nixpkgs.nixlore.dev> <31122.patch.4c5b9f442ce9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31122#discussion_r148481216
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme.nix b/nixos/modules/security/acme.nix
> @@ -139,6 +139,18 @@ in
> [...]
> +        description = ''
> +          If set to true, use Let's Encrypt's production environment
> +          instead of the staging environment. The main benefit of the
> +          staging environment is to get much higher rate limits.
> +
> +          See
> +          <literal>https://letsencrypt.org/docs/staging-environment</literal>
> +          for more detail.  ''; };

This is some weird closing of quotes and braces, please keep to the style used in the rest of this file :)

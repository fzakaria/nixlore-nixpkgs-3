From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] sourcehut: init
Date: Tue, 22 Jan 2019 16:34:42 +0000
Message-ID: <54425.rc249861111@nixpkgs.nixlore.dev>
In-Reply-To: <54425.r195107648@nixpkgs.nixlore.dev>
References: <54425@nixpkgs.nixlore.dev> <54425.r195107648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54425#discussion_r249861111
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/sr-ht.nix b/nixos/modules/services/misc/sr-ht.nix
> @@ -0,0 +1,771 @@
> [...]
> +    # Specifies the protocol (usually http or https) meta.sr.ht runs with.
> +    protocol=http
> +    #
> +    # Specifies the domain name meta.sr.ht is running on.
> +    domain=man.sr.ht.local
> +    #
> +    # A secret key to encrypt session cookies with.
> +    secret-key=CHANGEME

Shouldn't that be configurable?

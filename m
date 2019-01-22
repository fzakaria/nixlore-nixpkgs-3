From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] sourcehut: init
Date: Tue, 22 Jan 2019 16:43:03 +0000
Message-ID: <54425.rc249864675@nixpkgs.nixlore.dev>
In-Reply-To: <54425.rc249861486@nixpkgs.nixlore.dev>
References: <54425@nixpkgs.nixlore.dev> <54425.rc249861486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54425#discussion_r249864675
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/sr-ht.nix b/nixos/modules/services/misc/sr-ht.nix
> @@ -0,0 +1,771 @@
> [...]
> +    #
> +    # Your PGP key information (DO NOT mix up pub and priv here)
> +    # You must remove the password from your secret key, if present.
> +    # You can do this with gpg --edit-key [key-id], then use the passwd
> +    # command and do not enter a new password.
> +    pgp-privkey=
> +    pgp-pubkey=
> +    pgp-key-id=

By default they're unset, don't actually know if they are required yet.

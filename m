From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos: configurable system-wide malloc
Date: Wed, 24 Apr 2019 23:08:12 +0000
Message-ID: <60187.rc278350683@nixpkgs.nixlore.dev>
In-Reply-To: <60187.patch.a84be28270fe@nixpkgs.nixlore.dev>
References: <60187@nixpkgs.nixlore.dev> <60187.patch.a84be28270fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60187#discussion_r278350683
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/malloc.nix b/nixos/modules/config/malloc.nix
> @@ -0,0 +1,91 @@
> [...]
> +      type = types.enum ([ "libc" ] ++ attrNames providers);
> +      default = "libc";
> +      description = ''
> +        The system-wide memory allocator.
> +        </para>
> +
> +        <para>
> +        Briefly, the system-wide memory allcoator providers are:

Typo: "allcoator"

From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] firewall: Improve the comments (documentation)
Date: Wed, 18 Jan 2017 16:06:17 +0000
Message-ID: <21862.rc96669276@nixpkgs.nixlore.dev>
In-Reply-To: <21862.rc96667466@nixpkgs.nixlore.dev>
References: <21862@nixpkgs.nixlore.dev> <21862.rc96667466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21862#discussion_r96669276
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/firewall.nix b/nixos/modules/services/networking/firewall.nix
> @@ -4,17 +4,29 @@
> [...]
> -     these chain.
> +     this chain.
>  
> -   - ‘nixos-fw-accept’ is called for accepted packets.  If you want
> -     additional logging, or want to reject certain packets anyway, you
> -     can insert rules at the start of this chain.
> +   - ‘nixos-fw-rpfilter’ is used as the main chain in the raw table,
> +     called from the build-in ‘PREROUTING’ chain.  If the kernel supports it

Fixed, thanks :smile:

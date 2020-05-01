From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests: add systemd-networkd-ipv6-prefix-delegation
Date: Fri, 01 May 2020 14:39:15 +0000
Message-ID: <86471.rc418570314@nixpkgs.nixlore.dev>
In-Reply-To: <86471.rc418564417@nixpkgs.nixlore.dev>
References: <86471@nixpkgs.nixlore.dev> <86471.rc418564417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86471#discussion_r418570314
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-networkd-ipv6-prefix-delegation.nix b/nixos/tests/systemd-networkd-ipv6-prefix-delegation.nix
> @@ -0,0 +1,298 @@
> [...]
> +      };
> +    };
> +
> +    # This will be our (residential) router that receives the IPv6 prefix (IA_PD)
> +    # and /128 (IA_NA) allocation.
> +    #
> +    # Here we will actually start using networkd.
> +    router = {

No, CPE is too foreign to most people IMO.

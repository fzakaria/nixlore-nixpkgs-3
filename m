From: "P-E-Meunier" <P-E-Meunier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Introducing mkRustCrate
Date: Fri, 02 Jun 2017 09:22:44 +0000
Message-ID: <24991.rc119815135@nixpkgs.nixlore.dev>
In-Reply-To: <24991.rc119562935@nixpkgs.nixlore.dev>
References: <24991@nixpkgs.nixlore.dev> <24991.rc119562935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24991#discussion_r119815135
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
> @@ -128,6 +128,16 @@ in
> [...]
> +        default = true;
> +        description = ''
> +          Specifies whether the ports the SSH daemon listens on must
> +          be enabled in the firewall. If set to false, at least some
> +          of them must be open using the firewall module.
> +        '';
> +      };
> +

Done.

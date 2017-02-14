From: "ixmatus" <ixmatus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/78] Adding setcap-wrapper functionality to Nix
Date: Tue, 14 Feb 2017 14:54:36 +0000
Message-ID: <16654.rc101052058@nixpkgs.nixlore.dev>
In-Reply-To: <16654.rc101050860@nixpkgs.nixlore.dev>
References: <16654@nixpkgs.nixlore.dev> <16654.rc101050860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16654#discussion_r101052058
X-GitHub-Login: ixmatus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/wrappers/default.nix b/nixos/modules/security/wrappers/default.nix
> @@ -0,0 +1,215 @@
> [...]
> +          capabilities = "cap_net_raw+ep";
> +        };
> +      };
> +      description = ''
> +        This option allows the ownership and permissions on the setuid
> +        wrappers for specific programs to be overridden from the
> +        default (setuid root, but not setgid root).
> +

@edolstra okay, fixed.

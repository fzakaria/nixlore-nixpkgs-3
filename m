From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] xen: modular expression
Date: Sun, 05 Mar 2017 14:19:41 +0000
Message-ID: <23441.rc104313794@nixpkgs.nixlore.dev>
In-Reply-To: <23441.patch.916fa0a6102a@nixpkgs.nixlore.dev>
References: <23441@nixpkgs.nixlore.dev> <23441.patch.916fa0a6102a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23441#discussion_r104313794
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/xen/packages.nix b/pkgs/applications/virtualization/xen/packages.nix
> @@ -0,0 +1,64 @@
> [...]
> +        `qemu_xen-light` from nixpkgs.
> +      '';
> +    };
> +  };
> +
> +  xen-vanilla = xen_4_5-vanilla;
> +  xen-slim = xen_4_5-slim;
> +  xen-light = xen_4_5-light;

Why add a `light` version, if not many people will want it?

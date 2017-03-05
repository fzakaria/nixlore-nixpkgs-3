From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] xen: modular expression
Date: Sun, 05 Mar 2017 15:32:35 +0000
Message-ID: <23441.rc104315403@nixpkgs.nixlore.dev>
In-Reply-To: <23441.rc104313794@nixpkgs.nixlore.dev>
References: <23441@nixpkgs.nixlore.dev> <23441.rc104313794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23441#discussion_r104315403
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

Sorry, I misread the description and thought you implied you don't need the light version unless you know why you need it, whereas it is clear now you meant you don't need qemu-traditional unless you know why you need it.

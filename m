From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/virtualisation.podman: Init module
Date: Tue, 21 Apr 2020 09:04:41 +0000
Message-ID: <85604.rc412008584@nixpkgs.nixlore.dev>
In-Reply-To: <85604.rc411915511@nixpkgs.nixlore.dev>
References: <85604@nixpkgs.nixlore.dev> <85604.rc411915511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85604#discussion_r412008584
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/podman.nix b/nixos/modules/virtualisation/podman.nix
> @@ -0,0 +1,194 @@
> [...]
> +      pkgs.crun # Default container runtime (cgroups v2)
> +      pkgs.conmon # Container runtime monitor
> +      pkgs.skopeo # Interact with container registry
> +      pkgs.slirp4netns # User-mode networking for unprivileged namespaces
> +      pkgs.fuse-overlayfs # CoW for images, much faster than default vfs
> +      pkgs.utillinux # nsenter
> +      pkgs.iptables
> +    ]

I did not have to add it, but it's a good idea.

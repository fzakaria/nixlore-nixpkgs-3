From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] podman: Wrap packages required to run containers
Date: Wed, 29 Apr 2020 10:39:25 +0000
Message-ID: <86249.rc417220508@nixpkgs.nixlore.dev>
In-Reply-To: <86249.rc417103242@nixpkgs.nixlore.dev>
References: <86249@nixpkgs.nixlore.dev> <86249.rc417103242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86249#discussion_r417220508
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/podman/wrapper.nix b/pkgs/applications/virtualization/podman/wrapper.nix
> @@ -0,0 +1,47 @@
> [...]
> +, podman # Docker compat
> +, runc # Default container runtime
> +, crun # Default container runtime (cgroups v2)
> +, conmon # Container runtime monitor
> +, slirp4netns # User-mode networking for unprivileged namespaces
> +, fuse-overlayfs # CoW for images, much faster than default vfs
> +, utillinux # nsenter
> +, iptables

Added.

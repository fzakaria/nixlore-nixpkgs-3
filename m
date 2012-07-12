From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Xen for Linux 3.2
Date: Thu, 12 Jul 2012 22:11:47 +0000
Message-ID: <32.c6949341@nixpkgs.nixlore.dev>
In-Reply-To: <32@nixpkgs.nixlore.dev>
References: <32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32#issuecomment-6949341
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR has been sitting for quite a while, have any Xen users had a chance to test it?

On Jul 2, 2012, at 11:22 AM, Peter Simons reply@reply.github.com wrote:

> I don't use Xen myself, so I'd appreciate if someone who does could review those patches before pulling them into Nixpkgs.
> 
> You can merge this Pull Request by running:
> 
>  git pull https://github.com/peti/nixpkgs xen-update
> 
> Or you can view, comment on it, or merge it online at:
> 
>  https://github.com/NixOS/nixpkgs/pull/32
> 
> -- Commit Summary --
> - Add configuration to build a XEN-enabled variant of the Linux 3.2 kernel.
> - xen: update to version 4.1.2
> 
> -- File Changes --
> 
> M pkgs/applications/virtualization/xen/default.nix (16)
> A pkgs/os-specific/linux/kernel/linux-3.2-xen.nix (263)
> M pkgs/top-level/all-packages.nix (11)
> 
> -- Patch Links --
> 
>  https://github.com/NixOS/nixpkgs/pull/32.patch
>  https://github.com/NixOS/nixpkgs/pull/32.diff
> 
> ---
> 
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/pull/32

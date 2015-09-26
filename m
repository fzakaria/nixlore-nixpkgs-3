From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Unprivileged overlayfs mounts kernel patch from ubuntu
Date: Sat, 26 Sep 2015 08:43:32 +0000
Message-ID: <10067.c143412269@nixpkgs.nixlore.dev>
In-Reply-To: <10067@nixpkgs.nixlore.dev>
References: <10067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10067#issuecomment-143412269
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

+1

V pet., 25. sep. 2015 11:56 pop. je oseba Paul Colomiets <
notifications@github.com> napisala:

> This allows to create overlayfs mounts by unprivileged containers (i.e.
> in user and mount namespace). It's super-useful for containers.
>
> The patch is trivial as I understand from the patch description it
> does not have security implications (on top of what user namespaces
> already have). And it's enabled in ubuntu long time ago. Here is a proof:
>
> ## https://bugs.launchpad.net/ubuntu/+source/linux/+bug/1357025
>
> Sorry, I don't usually contribute kernel patches, so I'm not sure how to
> choose right kernel versions for the patch. I believe it works as long as
>
> ## overlayfs is in the kernel (which is >= 3.18 for mainline kernel).
>
> You can view, comment on, or merge this pull request online at:
>
>   https://github.com/NixOS/nixpkgs/pull/10067
> Commit Summary
> - Unprivileged overlayfs mounts kernel patch from ubuntu
>
> File Changes
> - _M_ pkgs/os-specific/linux/kernel/patches.nix
>   https://github.com/NixOS/nixpkgs/pull/10067/files#diff-0 (5)
> - _A_ pkgs/os-specific/linux/kernel/ubuntu-unprivileged-overlayfs.patch
>   https://github.com/NixOS/nixpkgs/pull/10067/files#diff-1 (69)
>
> Patch Links:
> - https://github.com/NixOS/nixpkgs/pull/10067.patch
> - https://github.com/NixOS/nixpkgs/pull/10067.diff
>
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/10067.

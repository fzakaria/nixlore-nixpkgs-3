From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] busybox: 1.24.2 -> 1.25.1
Date: Thu, 27 Oct 2016 13:29:29 +0000
Message-ID: <19910.rc85336181@nixpkgs.nixlore.dev>
In-Reply-To: <19910.rc85300286@nixpkgs.nixlore.dev>
References: <19910@nixpkgs.nixlore.dev> <19910.rc85300286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19910#discussion_r85336181
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/busybox/busybox-in-store.patch b/pkgs/os-specific/linux/busybox/busybox-in-store.patch
> @@ -1,15 +1,11 @@
> -Allow BusyBox to be invoked as "<something>-busybox". This is
> -necessary when it's run from the Nix store as <hash>-busybox during
> -stdenv bootstrap.

I can add it again, it was lost when I created the new patch file version.

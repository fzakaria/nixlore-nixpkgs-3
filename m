From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] busybox: 1.24.2 -> 1.25.1
Date: Thu, 27 Oct 2016 09:35:26 +0000
Message-ID: <19910.rc85300286@nixpkgs.nixlore.dev>
In-Reply-To: <19910.patch.a5c1985fef38@nixpkgs.nixlore.dev>
References: <19910@nixpkgs.nixlore.dev> <19910.patch.a5c1985fef38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19910#discussion_r85300286
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/busybox/busybox-in-store.patch b/pkgs/os-specific/linux/busybox/busybox-in-store.patch
> @@ -1,15 +1,11 @@
> -Allow BusyBox to be invoked as "<something>-busybox". This is
> -necessary when it's run from the Nix store as <hash>-busybox during
> -stdenv bootstrap.

Is it possible to keep this comment above?

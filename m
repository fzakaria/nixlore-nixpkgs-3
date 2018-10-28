From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filesystems: escape spaces in fstab with \040
Date: Sun, 28 Oct 2018 23:48:45 +0000
Message-ID: <49354.rc228771885@nixpkgs.nixlore.dev>
In-Reply-To: <49354.rc228761812@nixpkgs.nixlore.dev>
References: <49354@nixpkgs.nixlore.dev> <49354.rc228761812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49354#discussion_r228771885
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/fstab.nix b/nixos/tests/fstab.nix
> @@ -0,0 +1,48 @@
> +import ./make-test.nix ({ pkgs, lib, ... }:

Not zfs specific and you make good point so I'll just drop the test.

From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filesystems: escape spaces in fstab with \040
Date: Sun, 28 Oct 2018 19:39:22 +0000
Message-ID: <49354.rc228761812@nixpkgs.nixlore.dev>
In-Reply-To: <49354@nixpkgs.nixlore.dev>
References: <49354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49354#discussion_r228761812
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/fstab.nix b/nixos/tests/fstab.nix
> @@ -0,0 +1,48 @@
> +import ./make-test.nix ({ pkgs, lib, ... }:

Do you think we need an extra test for that? I don't see how this would break in future?

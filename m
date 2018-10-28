From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filesystems: escape spaces in fstab with \040
Date: Sun, 28 Oct 2018 20:43:25 +0000
Message-ID: <49354.rc228764326@nixpkgs.nixlore.dev>
In-Reply-To: <49354.rc228761812@nixpkgs.nixlore.dev>
References: <49354@nixpkgs.nixlore.dev> <49354.rc228761812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49354#discussion_r228764326
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/fstab.nix b/nixos/tests/fstab.nix
> @@ -0,0 +1,48 @@
> +import ./make-test.nix ({ pkgs, lib, ... }:

Fair enough. Take it or leave it I guess...

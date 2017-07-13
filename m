From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mounting /nix/store and updating grub results into unbootable system
Date: Thu, 13 Jul 2017 21:25:06 +0000
Message-ID: <14999.c315206561@nixpkgs.nixlore.dev>
In-Reply-To: <14999@nixpkgs.nixlore.dev>
References: <14999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14999#issuecomment-315206561
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has happened to me dozens of times because I was launching `nixos-rebuild` from a (root) nix-shell : see #27362 
Besides, I acknowledge that remounting the store read write (even willingly) is a bad pratice, but it should not result in an unbootable system.

From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 'nixos-rebuild (switch|boot)' doesn't name or date boot entries, or let you do so manually
Date: Sun, 22 Jan 2017 15:23:37 +0000
Message-ID: <22031.c274337227@nixpkgs.nixlore.dev>
In-Reply-To: <22031@nixpkgs.nixlore.dev>
References: <22031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22031#issuecomment-274337227
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something like #10996?

This only applies to `systemd-boot` as `grub` will  at least add a timestamp to the boot entries. We should unify the naming for all bootloaders.

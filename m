From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] display-manager: systemd-udev-settle serves no purpose, boot 10% faster
Date: Sat, 29 Apr 2017 06:55:33 +0000
Message-ID: <25311.c298151622@nixpkgs.nixlore.dev>
In-Reply-To: <25311@nixpkgs.nixlore.dev>
References: <25311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25311#issuecomment-298151622
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should probably just leave zfs alone for now then. 

According to git blame, @abbradar and @edolstra were the last to touch the lines related to ```systemd-udev-settle``` in [xserver.nix](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/x11/xserver.nix). Any thoughts on this?

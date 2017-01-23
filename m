From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services/printing/cupsd.nix is broken: fails to wire in (correctly installed) ghostscript
Date: Mon, 23 Jan 2017 16:38:45 +0000
Message-ID: <22062.c274540658@nixpkgs.nixlore.dev>
In-Reply-To: <22062@nixpkgs.nixlore.dev>
References: <22062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22062#issuecomment-274540658
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

..and it's a non-issue -- my `/etc/cups/cupsd.conf` was some odd stale non-symlinked version.

After its removal and a `nixos-rebuild switch` it became good and well.

The problem was purely local.

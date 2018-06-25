From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] casync: init at 2-152-ge4a3c5e
Date: Mon, 25 Jun 2018 01:26:22 +0000
Message-ID: <42541.c399806019@nixpkgs.nixlore.dev>
In-Reply-To: <42541@nixpkgs.nixlore.dev>
References: <42541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42541#issuecomment-399806019
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

updated PR to set `PKG_CONFIG_UDEV_UDEVDIR` instead of applying the patch.
We already do exactly the same in `pkgs/tools/misc/colord/default.nix`.

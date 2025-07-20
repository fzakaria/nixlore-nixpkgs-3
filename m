From: "merrkry" <merrkry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/snapper: create subvols automatically
Date: Sun, 20 Jul 2025 20:23:55 +0000
Message-ID: <368449.c3094754966@nixpkgs.nixlore.dev>
In-Reply-To: <368449@nixpkgs.nixlore.dev>
References: <368449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368449#issuecomment-3094754966
X-GitHub-Login: merrkry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20250720202355.nb2rcY_tJ0FH_fWE_bSxbAJRfaVrseRdrB-MIvOhU-k@z>

> root filesystem does not support subvolumes

then why would it appear in snapper config? afaik in config it should be something like `/persist`, which is the "real" btrfs subvol.

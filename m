From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immich: 3.4.3 -> 4.0.0
Date: Sat, 19 Dec 2026 21:47:28 +0000
Message-ID: <603364.c7875283441@nixpkgs.nixlore.dev>
In-Reply-To: <603364@nixpkgs.nixlore.dev>
References: <603364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603364#issuecomment-7875283441
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219214728.EVu1MYfzzoednTjKSioo0pJL6TSLy6vyL0vgnxPEReQ@z>

We may also want to consider including [the futo restic proxy](https://github.com/futo-org/backups) (my package.nix is [here](https://frodux.dev/Frodux/nixos/src/branch/main/packages/futo-restic-proxy/package.nix)) and [their fork of restic](https://github.com/futo-org/restic) itself ([my overlay](https://frodux.dev/Frodux/nixos/src/branch/main/overlays/default.nix#L91-L100)).

Restic alone for backups is theoretically sufficient though they told me in their discord I'd be missing out on speed and monitoring of the backups without them.

If not, a restic package option would be nice so that I can replace it with my build.

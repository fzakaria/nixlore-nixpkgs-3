From: "dlight" <dlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Allow boot in subdirectory of a partition (working, asking for agreement)
Date: Fri, 10 Jun 2022 08:57:50 +0000
Message-ID: <3111.c1152137998@nixpkgs.nixlore.dev>
In-Reply-To: <3111@nixpkgs.nixlore.dev>
References: <3111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3111#issuecomment-1152137998
X-GitHub-Login: dlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, what's the best way to do this in 2022? It's like booting into a btrfs subvolume, but without btrfs it's just a subdirectory.

Currently I'm using this in Arch https://aur.archlinux.org/packages/mkinitcpio-loop-subdir, is there an equivalent for NixOS?

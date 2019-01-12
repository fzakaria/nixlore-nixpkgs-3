From: "unode" <unode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Valid profile names for nixos-rebuild?
Date: Sat, 12 Jan 2019 22:05:32 +0000
Message-ID: <9800.c453784467@nixpkgs.nixlore.dev>
In-Reply-To: <9800@nixpkgs.nixlore.dev>
References: <9800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9800#issuecomment-453784467
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just bumped into this on `nixos-18.09`.
Used `test-name` as profile target. No GRUB entry generated.
Then tried `test_name` and I got a GRUB entry.

In both cases profiles in `/nix/var/nix/profiles/system-profiles` were created.

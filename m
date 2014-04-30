From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/38] Grub Update
Date: Wed, 30 Apr 2014 21:38:41 +0000
Message-ID: <2449.c41854301@nixpkgs.nixlore.dev>
In-Reply-To: <2449@nixpkgs.nixlore.dev>
References: <2449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2449#issuecomment-41854301
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as btrfs tests are concerned we should have a plain old root with no subvolumes, a root which is set as the default and placed in a subvolume, a separate subvolume for /boot and /nix, and then a combination of default subvolume + /boot on it's own. Again, a separate /boot on ext2 + btrfs root would also be good.

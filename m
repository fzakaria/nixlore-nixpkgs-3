From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Encrypted root filesystem regression
Date: Sun, 17 May 2015 19:04:41 +0000
Message-ID: <7859.c102835795@nixpkgs.nixlore.dev>
In-Reply-To: <7859@nixpkgs.nixlore.dev>
References: <7859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7859#issuecomment-102835795
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same problem on my machine with a standard ext4 root file system; no btrfs, LVM, or any other fancy stuff is involved. The `nixos-unstable` channel version before that, 15.05pre61665.4c01e6d (Dingo), used to work fine.

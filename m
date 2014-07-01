From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installing ZFS on the initial boot
Date: Tue, 01 Jul 2014 12:19:05 +0000
Message-ID: <3125.c47648738@nixpkgs.nixlore.dev>
In-Reply-To: <3125@nixpkgs.nixlore.dev>
References: <3125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3125#issuecomment-47648738
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@CMCDragonkai How have you configured your filesystems in /etc/nixos/hardware-configuration.nix ?
Also, have you set the mountpoint property of your ZFS filesystems to legacy, including the root filesystem?

For what it's worth, I have ZFS as my root filesystem in 2 of my systems and none of them have that error.

From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installing ZFS on the initial boot
Date: Sun, 29 Jun 2014 10:27:02 +0000
Message-ID: <3125.c47450772@nixpkgs.nixlore.dev>
In-Reply-To: <3125@nixpkgs.nixlore.dev>
References: <3125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3125#issuecomment-47450772
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yea straight after that I went `modprobe zfs` - no output.

So is it safe to proceed trying to install zfs? Because I see all those errors after `nixos-rebuild switch`. I get the feeling that by putting zfs inside the configuration.nix, it is not only trying to install zfs, but trying to run it too. But at this point, there's nothing to run. Is it correct to suggest that perhaps we need a method to install ZFS without trying to run it?

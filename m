From: "rardiol" <rardiol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: /tmp has wrong permissions on install
Date: Sat, 18 Feb 2017 22:52:40 +0000
Message-ID: <22413.c280881326@nixpkgs.nixlore.dev>
In-Reply-To: <22413@nixpkgs.nixlore.dev>
References: <22413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22413#issuecomment-280881326
X-GitHub-Login: rardiol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't reinstalled to try it, but I don't think the problem is specifically if /tmp is a separate partition( and it's not in my case, it's a btrfs subvolume). I guess it always happens if /tmp is already there with the wrong permissions before running nixos-install, be it a subvolume, a directory or a partition.

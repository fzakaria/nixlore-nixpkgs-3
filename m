From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: When generating /etc/fstab, ZFS and NFS filesystems shouldn't be checked
Date: Wed, 21 Jan 2015 10:08:31 +0000
Message-ID: <5499.c70812645@nixpkgs.nixlore.dev>
In-Reply-To: <5499@nixpkgs.nixlore.dev>
References: <5499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5499#issuecomment-70812645
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sorry for the delay, and I come back requesting more tweaks :grin: :
- move the common case of fs.noCheck to the front
- move fsType "none" into the filesystems to skip
- remove the unneeded parenthesis around `(skipCheck fs)`

looks a lot cleaner in any case!

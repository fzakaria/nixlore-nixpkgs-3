From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub: Allow setting the boot root explicitly
Date: Wed, 30 Apr 2014 20:27:49 +0000
Message-ID: <2456.c41846076@nixpkgs.nixlore.dev>
In-Reply-To: <2456@nixpkgs.nixlore.dev>
References: <2456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2456#issuecomment-41846076
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I said in the commit message, if /boot is on a subvolume it will have a different device than / but from grub's perspective its files won't be at the root of the device.

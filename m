From: "nrolland" <nrolland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing WiFi driver while installing NixOS 16.03 on my Mac Mini 7,1
Date: Tue, 12 Aug 2025 10:29:31 +0000
Message-ID: <15162.c3178745650@nixpkgs.nixlore.dev>
In-Reply-To: <15162@nixpkgs.nixlore.dev>
References: <15162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15162#issuecomment-3178745650
X-GitHub-Login: nrolland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to build a new minimal image for `x86_64-linux` for 25.05 with Broadcom drivers, but it seems that the default `tmpfs` is not big enough, which opens a new can of worms. 


If anyone can post the custom iso for 25.05 for x86_64 it would be greatly appreciated...
(isn't there some online tool that we could use to build custom config like this  ? )

PS : bluetooth tethering with the graphical 25.11 install is the simplest way to make the wifi works (with plain configuration.nix changes)

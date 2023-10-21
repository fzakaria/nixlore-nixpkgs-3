From: "adminy" <adminy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/networking: set broadcast address
Date: Sat, 21 Oct 2023 12:48:44 +0000
Message-ID: <45003.c1773780344@nixpkgs.nixlore.dev>
In-Reply-To: <45003@nixpkgs.nixlore.dev>
References: <45003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45003#issuecomment-1773780344
X-GitHub-Login: adminy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be a useful thing to be able to set. I've got wifi and lan(cabled) connected at the same time.
Wifi has this:
    inet 192.168.1.158/24 brd 192.168.1.255 scope global dynamic noprefixroute wlan0
lan only has this:
    inet 192.168.1.93/24 scope global eth0

so its missing the brd address. How does everyone else deal with this ?

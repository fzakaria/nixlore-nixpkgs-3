From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-networkd's DHCPServer does not start a DHCP server.
Date: Fri, 22 Nov 2019 14:05:55 +0000
Message-ID: <73504.c557544364@nixpkgs.nixlore.dev>
In-Reply-To: <73504@nixpkgs.nixlore.dev>
References: <73504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73504#issuecomment-557544364
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wouldn't propose to provide a curated set of commits. We should rewind to systemd-stable, plus our NixOS-specific patches on top (maybe push to a v243-1 branch to not mess with the existing v243 one)

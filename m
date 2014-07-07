From: "christianlask" <christianlask@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd journal is no longer readable by users in "systemd-journal" group
Date: Mon, 07 Jul 2014 08:04:09 +0000
Message-ID: <2865.c48150595@nixpkgs.nixlore.dev>
In-Reply-To: <2865@nixpkgs.nixlore.dev>
References: <2865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2865#issuecomment-48150595
X-GitHub-Login: christianlask
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wmertens Thanks for the links. It shouldn't be the case that we have to set the permissions ourselves, right? A user being in the group `systemd-journal` should be able to execute `journalctl -f` to view the system's logs.

@bjornfor Looking forward to the next change then. I wonder, however, whether it will resolve my problem since it is probably due to `ZFS`.

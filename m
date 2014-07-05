From: "christianlask" <christianlask@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd journal is no longer readable by users in "systemd-journal" group
Date: Sat, 05 Jul 2014 08:46:14 +0000
Message-ID: <2865.c48081465@nixpkgs.nixlore.dev>
In-Reply-To: <2865@nixpkgs.nixlore.dev>
References: <2865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2865#issuecomment-48081465
X-GitHub-Login: christianlask
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor I am having this issue, too. When I do a `nixos-rebuild switch`, there is a message complaining that `setfacl` on `/var/log/journal` failed. Wondered whether you get the same or if it is just me.

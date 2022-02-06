From: "joeyaiello" <joeyaiello@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ssh-add doesn't work anymore
Date: Sun, 06 Feb 2022 00:12:00 +0000
Message-ID: <50455.c1030718207@nixpkgs.nixlore.dev>
In-Reply-To: <50455@nixpkgs.nixlore.dev>
References: <50455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50455#issuecomment-1030718207
X-GitHub-Login: joeyaiello
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@happysalada just wanted to let you know that I _was_ having the same problem, even after a reboot. Just did a `nixos-rebuild switch --upgrade`, checked `systemctl` with the same command as you, and now it's working fine. 

I only installed NixOS for the first time a few weeks ago, so maybe something got fixed somewhere, but it's worth a shot.

Also, I'm not running any kind of Xorg server or WM if that helps anyone.

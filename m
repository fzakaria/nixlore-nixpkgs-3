From: "philandstuff" <philandstuff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnome forces keyring ssh info into SSH_AUTH_SOCK
Date: Sat, 18 Jun 2016 13:23:14 +0000
Message-ID: <8356.c226942273@nixpkgs.nixlore.dev>
In-Reply-To: <8356@nixpkgs.nixlore.dev>
References: <8356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8356#issuecomment-226942273
X-GitHub-Login: philandstuff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes. I think disabling ssh support by editing `/etc/xdg/autostart/gnome-keyring-ssh.desktop` in the system profile is my preferred way of doing this, if it's possible. I've [asked a question on nix-dev](http://lists.science.uu.nl/pipermail/nix-dev/2016-June/020790.html) about it.

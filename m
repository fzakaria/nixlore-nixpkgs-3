From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NetworkManager: Can't connect to VPN
Date: Sun, 14 Jul 2019 11:51:13 +0000
Message-ID: <64259.c511196238@nixpkgs.nixlore.dev>
In-Reply-To: <64259@nixpkgs.nixlore.dev>
References: <64259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64259#issuecomment-511196238
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that fixing `gnome-keyring` for Pantheon and enabling `programs.nm-applet.enable` allows me to use `Store the password only for this user` for wifi connections and for OpenVPN username password.

https://github.com/worldofpeace/nixpkgs/commit/fea0522c0dce9dc155f4321b010692d9b2f12634 and https://github.com/worldofpeace/nixpkgs/commit/14c6133d7eeccceec5e4d17b985ba1ec93fe32ba.
Though I'm not so confidant in the correctness of https://github.com/worldofpeace/nixpkgs/commit/fea0522c0dce9dc155f4321b010692d9b2f12634.

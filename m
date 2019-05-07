From: "dguibert" <dguibert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/wireguard: setup interface with systemd-networkd
Date: Tue, 07 May 2019 12:11:00 +0000
Message-ID: <45392.c490053055@nixpkgs.nixlore.dev>
In-Reply-To: <45392@nixpkgs.nixlore.dev>
References: <45392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45392#issuecomment-490053055
X-GitHub-Login: dguibert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Heya. I recently got a patch merged in systemd that adds a `PrivateKeyFile` option to the netdev spec [systemd/systemd#11861](https://github.com/systemd/systemd/pull/11861) . However we do not ship this yet but would be nice to add that to the future instead of the scripts.

Great! I've just updated to whole branch with the last commit supporting this new option.

PS: Maybe a presharedKeyFile option could be also added to systemd ;-)

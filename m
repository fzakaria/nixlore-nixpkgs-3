From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/wireguard: setup interface with systemd-networkd
Date: Sun, 05 May 2019 09:52:01 +0000
Message-ID: <45392.c489410145@nixpkgs.nixlore.dev>
In-Reply-To: <45392@nixpkgs.nixlore.dev>
References: <45392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45392#issuecomment-489410145
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Heya. I recently got a patch merged in systemd that adds a `PrivateKeyFile` option to the netdev spec https://github.com/systemd/systemd/pull/11861 . However we do not ship this yet but would be nice to add that to the future instead of the scripts.

Anyhow. I'd like to see this merged. So I'll happily take another pass to see if we didn't miss anything . I'll put it on my list.
Also ping @grahamc  as he recently changed some things on master concerning keyfiles

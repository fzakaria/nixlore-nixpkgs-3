From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Partial autogeneration of AppArmor profiles?
Date: Thu, 10 Dec 2015 18:49:48 +0000
Message-ID: <11610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11610
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking through [here](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/torrent/transmission.nix#L108-L144), it seems like much of the current profile is just enumerating runtime dependencies, and most of the rest is covering where runtime state goes. Could we come up with a decent approximation for something that computes such a list on the fly, but also allows manual tweaks?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11610

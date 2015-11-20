From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: defaultGateway not changed after nixos-rebuild switch
Date: Fri, 20 Nov 2015 21:24:49 +0000
Message-ID: <11176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11176
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changing **networking.defaultGateway** should take effect after `nixos-rebuild switch`, but i have still the old gateway (checked with `route -n`)

i had to `systemctl restart network-addresses-eth0.service` manually.

cc @wkennington

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11176

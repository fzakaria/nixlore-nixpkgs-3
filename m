From: "calbrecht" <calbrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] networkd: add IPForward IPMasquerade options, DHCPServer section
Date: Wed, 23 Dec 2015 05:09:32 +0000
Message-ID: <11896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11896
X-GitHub-Login: calbrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This enables to configure options thet were lately introduced into systemd-networkd.

[Network]
  IPForward v219
  IPMasquerade v219

[DHCPServer] v226

for details see man systemd.network

I use them already in my present [configuration.nix](https://gist.github.com/calbrecht/055bf83943afbeb9bcbe#file-configuration-nix-L439) to serve a vagrant-lxc development box.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11896
base-commit: 5b10c116169666eb3c648e45d577df39cbe5d61d

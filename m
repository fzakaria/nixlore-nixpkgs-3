From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-containers: add support for running on non nixos, non systemd machines
Date: Fri, 25 Apr 2014 07:57:36 +0000
Message-ID: <2386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2386
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently nixos-containers could be only run on nixos machines. It would be great if it would be possible to run them on non nixos linux machines using something like `lxc` or `libvirt-lxc`. I already made this possible, but it's a hackup `https://github.com/kiberpipa/nix-rehash/blob/master/container.nix`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2386

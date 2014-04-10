From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos: disable ntp on containers by default
Date: Thu, 10 Apr 2014 10:31:21 +0000
Message-ID: <2199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2199
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had problems with starting ntp in containers(lxc and libvirt-lxc), so i think it should be disabled by default.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2199
base-commit: 3ada08785f2bd191d3195e332b5c225f1d730038

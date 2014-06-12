From: "chrisfarms" <chrisfarms@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Add openvswitch package + basic nixos module to enable it
Date: Thu, 12 Jun 2014 13:22:40 +0000
Message-ID: <2917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2917
X-GitHub-Login: chrisfarms
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds:
- Openvswitch package
- The beginnings of a nixos module to configure it
- Adds the ovs-\* tools to libvirtd's path so that libvirtd can manage the vswitch.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2917
base-commit: 80b701ca94a8b781adb2b08aea0e1308c3a140a2

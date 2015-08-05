From: "anderspapitto" <anderspapitto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] dnsmasq restarts if /etc/hosts file is changed by nixos-rebuild
Date: Wed, 05 Aug 2015 10:39:00 +0000
Message-ID: <9122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9122
X-GitHub-Login: anderspapitto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes issue #8874. Tested locally by changing networking.extraHosts and verifying that 'nixos-rebuild switch' caused the service to restart

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9122
base-commit: 661e1016b19eaa1f8d3453ad3e0d8e29778244e1

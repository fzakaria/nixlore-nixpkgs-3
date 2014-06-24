From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] Update isc-dhcp to the latest version
Date: Tue, 24 Jun 2014 22:58:48 +0000
Message-ID: <3074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3074
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patchset bumps dhcpd to the latest version as well as builds dhcpd with paranoia enabled. This allows for the additional dhcpd options to drop privileges (-user, -group, -chroot).

Additionally, this updates the nixos dhcp module to drop privileges by default to user nobody and group nogroup.

I tested this with privilege dropping enabled on my local dhcp server and all seems to be in working order.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3074
base-commit: 6c2763c3bf2ca6be4c71fd12ec99925599352591

From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos: fix linux containers (systemd-nspawn, lxc, lxc-libvirt)
Date: Sun, 23 Mar 2014 14:48:18 +0000
Message-ID: <2008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2008
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Make dhcp work, use dhcpcd without udev in container
- Make login shell work, patch getty to not wait for /dev/tty0
- Make ssh work, sshd/pam do not start session

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2008
base-commit: c814dab2eeb97c15f4a309e69435988fc3e65c6a

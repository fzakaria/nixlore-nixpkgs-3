From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnome3 loses contents of "default" profile
Date: Fri, 12 Oct 2018 07:48:02 +0000
Message-ID: <48255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48255
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My NixOS system has plenty of packages installed in `/nix/var/nix/profiles/default`. This used to work fine, i.e. the GNOME3 desktop always found those applications. After the recent switch to gdm, however, I regularly log in and all those applications have disappeared from the applications menu. At that point, the only thing that appears to help is to reboot the machine. Once the machine has restarted, all applications from that profile are visible again.

I use a current version of `nixos-unstable` @ 0a7e258012b.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/48255

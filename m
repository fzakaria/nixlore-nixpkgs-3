From: "Pitometsu" <Pitometsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: collisions
Date: Sun, 22 Nov 2015 02:22:39 +0000
Message-ID: <11200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11200
X-GitHub-Login: Pitometsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got something like "collision between `/nix/store/cviz20jv8f1vs9pi9md64cvw39z5a85z-util-linux-2.26.2/bin/mount` and `/nix/store/vh8554xqwr9aip4l0r2q9q0712mip237-util-linux-2.26.2/bin/mount`'" on each time I install something by nixos-rebuild switch.
I have `utillinuxCurses` in `systemPackages`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11200

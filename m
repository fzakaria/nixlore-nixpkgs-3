From: "phryneas" <phryneas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixpkgs/pkgs/os-specific/linux/pcmciautils/default.nix in 14.12 pointing to .tar.bz, not .tar.gz
Date: Sat, 14 Mar 2015 16:58:32 +0000
Message-ID: <6809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6809
X-GitHub-Login: phryneas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, the download link given in https://github.com/NixOS/nixpkgs/blob/release-14.12/pkgs/os-specific/linux/pcmciautils/default.nix is not correct any more - this is fixed in master but leaves this un-installable in 14.12. For reference see:
https://www.kernel.org/pub/linux/utils/kernel/pcmcia/

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6809

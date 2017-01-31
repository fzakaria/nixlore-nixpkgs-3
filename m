From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: man path not reliable
Date: Tue, 31 Jan 2017 15:09:09 +0000
Message-ID: <22318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22318
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you get `~/.nix-profile/man` from some (bogus) package, `~/.nix-profile/share/man` isn't used anymore.  This happened to me due to `gwenview` propagating `lmdb`.  Affected: current man on both master and 16.09.  It's possible the same happens with `/run/current-system/sw/`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22318

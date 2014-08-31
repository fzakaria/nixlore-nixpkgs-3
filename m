From: "aristidb" <aristidb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Boot broken since GRUB update
Date: Sun, 31 Aug 2014 08:38:14 +0000
Message-ID: <3888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3888
X-GitHub-Login: aristidb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Booting any (!), even old, NixOS configuration fails for me since GRUB was updated.

I believe it is because my / is in an encrypted volume, and the new code doesn't copy the kernel to /boot anymore.

Please revert until this is fixed.

@wkennington @7c6f434c

---
GitHub: https://github.com/NixOS/nixpkgs/issues/3888

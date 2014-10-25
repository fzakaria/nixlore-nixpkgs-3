From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ISO boot: frequent graphics problems
Date: Sat, 25 Oct 2014 14:08:16 +0000
Message-ID: <4659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4659
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

People tend to report they fail to boot unless with `nomodeset` flag in grub. As modesetting is hardly important during installation, I think this should be the default.

I don't know why this happens. Maybe due to kernel being too old (for the HW in question).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4659

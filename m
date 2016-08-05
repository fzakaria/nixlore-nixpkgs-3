From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Grub should check if kernel/initrd/init exist while generating the grub.cfg
Date: Fri, 05 Aug 2016 10:40:07 +0000
Message-ID: <17531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17531
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It can happen that `install-grub.pl` generates invalid grub entries and results into unbootable system. We should sanity check if referenced files exist upon install.

Fixes https://github.com/NixOS/nixpkgs/issues/14999

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17531

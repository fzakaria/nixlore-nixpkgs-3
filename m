From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] initrd.availableKernelModules: add support for keyboards
Date: Tue, 12 Aug 2014 18:05:13 +0000
Message-ID: <3553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3553
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Meant as a replacement for #2169.

BTW, I don't really orient in the files I changed, but it seems we could factor out a common list of essential initrd modules, which would be used both by installer media and regular systems.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3553
base-commit: bcdbbf3ea158b694192e12be9e719ec653b94fc2

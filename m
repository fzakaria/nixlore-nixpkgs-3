From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] udisks2: fix udev rules file
Date: Tue, 15 Dec 2015 15:10:37 +0000
Message-ID: <11743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11743
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This properly hides system partitions (like EFI or Windows recovery) from UDisks.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11743
base-commit: 13548530a6be1a1d112239b322eed02e7d32e738

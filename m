From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Declarative partitioning with systemd-repart/growfs/makefs
Date: Wed, 06 May 2020 10:04:32 +0000
Message-ID: <87073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87073
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently we are still manually partition block devices and formatting them with filesystems. However with systemd 245 there is support for declarative disk management. The question is do we need anything beyond a simple module + documentation to support this feature?


https://www.freedesktop.org/software/systemd/man/systemd-repart.html#
https://www.freedesktop.org/software/systemd/man/systemd-growfs.html#

---
GitHub: https://github.com/NixOS/nixpkgs/issues/87073

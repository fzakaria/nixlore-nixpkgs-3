From: "mehlon" <mehlon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: squashfsTools: add lzo compression support
Date: Wed, 25 Dec 2019 17:09:26 +0000
Message-ID: <76507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76507
X-GitHub-Login: mehlon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [LibreELEC][1] build for Raspberry Pi compresses its /flash/SYSTEM squashfs with LZO.
But the current squashfsTools package does not include support for it.
It might make sense to add this by default since the [Arch Linux][2] and [Ubuntu][3] packages do this too.


[1]: https://libreelec.tv/
[2]: https://www.archlinux.org/packages/community/x86_64/squashfs-tools/
[3]: https://packages.ubuntu.com/eoan/squashfs-tools

---
GitHub: https://github.com/NixOS/nixpkgs/issues/76507

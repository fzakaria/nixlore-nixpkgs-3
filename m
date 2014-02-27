From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] criu: version 1.2
Date: Thu, 27 Feb 2014 18:23:49 +0000
Message-ID: <1849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1849
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This expression adds the CRIU tools, or "Checkpoint/Restore In Userspace" tools, for Linux users.

CRIU is an attempt to get full checkpoint/restore working mostly in userspace on Linux. As of Kernel 3.11, the mainline kernel has full support for CRIU, and this functionality works very well (including freezing things like LXC containers).

While this technically depends on a specific kernel version in some sense, it doesn't use any of it in the build process, so I didn't add it under `linuxPackages`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1849
base-commit: b57ee8c33104523cd64426dd77770f0adc9731b3

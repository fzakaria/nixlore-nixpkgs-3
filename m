From: "KoviRobi" <KoviRobi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: syslinux: mtools runtime dependency
Date: Sun, 23 Aug 2015 18:11:40 +0000
Message-ID: <9412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9412
X-GitHub-Login: KoviRobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Syslinux fails with  `sh: mcopy: command not found` when mtools is not installed, on 15.08pre67355.1357692 (Dingo).

To reproduce just try running `syslinux --install [device]` with mcopy not in `$PATH`.

I would do this myself but I am not sure how to manually add runtime dependencies.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9412

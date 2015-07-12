From: "sorokin" <sorokin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: no asound.conf from host-etc in steam-chroot-env
Date: Sun, 12 Jul 2015 09:35:46 +0000
Message-ID: <8767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8767
X-GitHub-Login: sorokin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

steam-chroot-env symlinks lots of files from /host-etc to /etc, but asound.conf is not one of them. On my laptop without asound.conf I don't have sound at all. Therefore I don't have sound in steam games.

When I symlinked /host-etc/asound.conf to /etc/asound.conf everything worked as expected.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8767

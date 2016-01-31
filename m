From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Chromium + enablePepperFlash is now giving me chromium-binary-plugins-flashVersion.2.999.999
Date: Sun, 31 Jan 2016 04:22:23 +0000
Message-ID: <12710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12710
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks a number of sites because they expect a Flash version of 10,1.

|  |  |
| --- | --- |
| Name: | Shockwave Flash |
| Description: | Shockwave Flash /nix/store/5bz75h4hk1nxbzak1rf7s207gipd6cgq-chromium-binary-plugins-flashVersion.2 r999 |
| Version: | /nix/store/5bz75h4hk1nxbzak1rf7s207gipd6cgq-chromium-binary-plugins-flashVersion.2.999.999 |
| Location: | /nix/store/5bz75h4hk1nxbzak1rf7s207gipd6cgq-chromium-binary-plugins-flash/lib/libpepflashplayer.so |
| Type: | PPAPI (out-of-process) |

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12710

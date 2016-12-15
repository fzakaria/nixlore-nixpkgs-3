From: "spacekitteh" <spacekitteh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Investigate using OverlayFS for nixos containers
Date: Thu, 15 Dec 2016 15:21:03 +0000
Message-ID: <21183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21183
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that OverlayFS [supports SELinux](https://www.phoronix.com/scan.php?page=news_item&px=Linux-4.9-Security), it is much more suitable for linux containers. Thus, it should be investigated.

(Sidenote: how do nixos-containers and LXC compare?)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21183

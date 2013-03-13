From: "cpages" <cpages@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/21] wayland: add weston and dependencies
Date: Wed, 13 Mar 2013 22:06:12 +0000
Message-ID: <378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378
X-GitHub-Login: cpages
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds weston, the reference implementation of a compositor/wm for wayland.

I base it on x-updates as it needs mesa-9. I added wayland as a dependency for mesa, to enable the corresponding backend. Other than that, there are no relevant changes.

For now it does not support running x apps, as this depends on packaging a -dev version of Xorg.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/378
base-commit: dc5c4917a5568c0fb28b97d0cf2d5c0dbfe246ca

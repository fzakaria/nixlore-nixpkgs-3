From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nixpkgs performance regression
Date: Thu, 14 Aug 2014 17:15:59 +0000
Message-ID: <3594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3594
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doing `nix-env -qa` on master now takes 2.81s on my system, while on the 14.04 branch it was only 1.72s, a 63% increase. Meanwhile the number of packages only increased by 9%.

We should do a bisect to figure out what caused the slowdown.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/3594

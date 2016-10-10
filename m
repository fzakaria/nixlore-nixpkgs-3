From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ghcjs broken since 09-26
Date: Mon, 10 Oct 2016 08:18:23 +0000
Message-ID: <19417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19417
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ghcjs is broken, because of problems with version pinning: https://hydra.nixos.org/build/41499439/nixlog/56
I assume it has something to do with how `stage2` pins the versions of some of the packages, but I’m not sure.

cc @cstrahan @jwiegley

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19417

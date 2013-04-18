From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] xorg updates
Date: Thu, 18 Apr 2013 19:41:25 +0000
Message-ID: <471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting the x-updates branch closer to merging (to master). After some research I thought that we should probably choose the 1.13 branch of xorg-server. Here's the change. Ideas welcome. My machine now builds a superset of xorg modules than in master :-)
- update pixman to later, cairo-preferred version
- update xorgserver to 1.13.4
- update some modules to work with the newer server
- fix many other modules via overrides
- huge cleanup in overrides via better propagation
  and pixman include flattening
- URLs of XCB stuff have been moved

---
GitHub: https://github.com/NixOS/nixpkgs/pull/471
base-commit: b37b73a56c26d1d77acefdaf66fce580c73e3149

From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: First-class Wayland support in Nixpkgs - meta/tracking issue
Date: Tue, 24 Oct 2017 07:20:03 +0000
Message-ID: <30753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30753
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Refer to this project instead: https://github.com/NixOS/nixpkgs/projects/11



## Issue description

Eventually we will (will we?) move to Wayland instead of X so let's gather all the issues here that are related to that. The added benefit is that it should make it easier to get more people to try out wayland.

- [ ] Anti-aliasing disabled in konsole when running as a wayland session, #30752
- [ ] KDE Wayland session uses llvmpipe for OpenGL, not hardware acceleration, #30649 
- [ ] SDL: wayland support, #30827 
- [ ] xwayland: enable acceleration with help of glamor, #30828

References:
 - #30493

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30753

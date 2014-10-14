From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vim-command-t has wrong hash?
Date: Tue, 14 Oct 2014 13:13:43 +0000
Message-ID: <4520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4520
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://travis-ci.org/NixOS/nixpkgs/builds/37909057#L5283
No time to investigate right now.

```
/wincent/Command-T/archive/1.8.tar.gz
5r8bs9rmnjfzzj3d3-1.8.tar.gz' should have sha256 hash `0008ccir9hrcsxx32j81ih767a4k1p95dn4mw7xl1vkf5qln91md', instead has `0av1hdd09wnjwgb3kfg6yx2fjzf6k8v0l1nw5m3ylch2d0sfb3cr'
building path(s) `/nix/store/a6qa0i0qbknkbw8q4vm9gv8dl96x6h96-bijiben-3.10.2.tar.xz'
cannot build derivation `/nix/store/1a9nhjhsfkzra4740h70xd7fy5ff1igi-vim-command-t-1.8.drv': 1 dependencies couldn't be built
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4520

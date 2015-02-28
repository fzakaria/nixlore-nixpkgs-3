From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fix to: ~/.nix-defexpr wasn't created
Date: Sat, 28 Feb 2015 14:32:33 +0000
Message-ID: <6606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6606
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

warning: i did not build the documentation so i don't know how it looks.
# nix-build

i tried though

```
% nix-build nixos/release.nix -A manual.x86_64-linux 
these derivations will be built:
  /nix/store/4lmdg7gidgaj29mggfyv2p99k5qdxsxp-nixos-manual.drv
building path(s) ‘/nix/store/ywby4c0kpvjaq1r53b18swylydzy2234-nixos-manual’
manual.xml:16: element tgroup: Relax-NG validity error : Did not expect element tgroup there
manual.xml:9: element para: Relax-NG validity error : Did not expect element para there
manual.xml:35: element para: Relax-NG validity error : Element chapter has extra content: para
manual.xml:5: element chapter: Relax-NG validity error : Element part has extra content: chapter
manual.xml:7: element info: Relax-NG validity error : Element book has extra content: info
manual.xml fails to validate
builder for ‘/nix/store/4lmdg7gidgaj29mggfyv2p99k5qdxsxp-nixos-manual.drv’ failed with exit code 3

```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6606
base-commit: 9395a4c645530d17e21b76f46384954d2417a668

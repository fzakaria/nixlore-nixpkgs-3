From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Wrong Nix expression URL for rxvt_unicode-with-plugins
Date: Fri, 06 Sep 2019 12:30:24 +0000
Message-ID: <68202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68202
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

[rxvt_unicode-with-plugins](https://nixos.org/nixos/packages.html?attr=rxvt_unicode-with-plugins&channel=nixos-19.03&query=rxvt) links to [pkgs/build-support/trivial-builders.nix](https://github.com/NixOS/nixpkgs/blob/bd6ba87381ef6274a830253b60e481209d4d7c7d/pkgs/build-support/trivial-builders.nix#L7), which looks completely wrong. There's no reference to rxvt in that file.

Maintainer information:
```yaml
attribute:
  - rxvt_unicode-with-plugins
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/68202

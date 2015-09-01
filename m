From: "ctheune" <ctheune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: go depending on procps?
Date: Tue, 01 Sep 2015 10:59:35 +0000
Message-ID: <9592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9592
X-GitHub-Login: ctheune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just updated my nixos-unstable channel tracking branch and got this when trying to build syncthing:

```
installing ‘go1.5-syncthing-0.11.21’
error: Package ‘procps-3.3.11’ in ‘/Users/ctheune/Code/nixpkgs.ctheune.vagrant/nixpkgs.ctheune/pkgs/os-specific/linux/procps-ng/default.nix:26’ is not supported on ‘x86_64-darwin’, refusing to evaluate.
```

This is new - I'm getting a lot of packages build, not sure what the dependency tree is here.

I'm trying to work around this by allowing broken packages for now ...

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9592

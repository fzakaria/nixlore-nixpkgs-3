From: "samuelrivas" <samuelrivas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Add sitePackages to pypy's passthru
Date: Tue, 21 Jul 2015 12:18:05 +0000
Message-ID: <8919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8919
X-GitHub-Login: samuelrivas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should fix the problem of nox-review crashing with

```
error: attribute ‘sitePackages’ missing, at /home/blah/.nox/nixpkgs/pkgs/top-level/python-packages.nix:7513:19
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8919
base-commit: fdbd928fcea1da6466723826c1de73aaf675570e

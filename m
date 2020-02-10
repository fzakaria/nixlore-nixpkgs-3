From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: metrics job is broken on master
Date: Mon, 10 Feb 2020 13:46:28 +0000
Message-ID: <79709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79709
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The metrics job is broken on the master branch.

**To Reproduce**
```
]$ nix-build -A metrics pkgs/top-level/release.nix
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/79709

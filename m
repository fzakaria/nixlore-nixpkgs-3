From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.pyopenssl fails to build
Date: Fri, 03 Jan 2020 13:17:30 +0000
Message-ID: <76879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76879
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
```
nix-build -A python3Packages.pyopenssl --check
```

Apparently the build did succeed on Hydra.

nixpkgs at c4f6aff9dd318a792461f6f42733a38ea60c9a49

cc @knedlsepp

---
GitHub: https://github.com/NixOS/nixpkgs/issues/76879

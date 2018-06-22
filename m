From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] xcode: add xcodeVer to system
Date: Fri, 22 Jun 2018 21:24:47 +0000
Message-ID: <42399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42399
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This version number controls which xcode version to use when building
cross to iOS.

The default "darwin.xcode" attribute can be referred to to find the "right" xcode to use for your system. It will default to 9.4 (latest) on non-prebuilt targets.

/cc @alexfmpe

---
GitHub: https://github.com/NixOS/nixpkgs/pull/42399
base-commit: b385d0469777f77907d365b61c0ef4a51769136e

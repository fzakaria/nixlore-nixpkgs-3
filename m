From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] idrisPackages: Fix overrides not applying
Date: Fri, 02 Aug 2019 14:45:01 +0000
Message-ID: <65794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65794
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously when overriding idrisPackages, it wouldn't work properly because it
took idrisPackages from the pkgs set

Fixes https://github.com/NixOS/nixpkgs/issues/64807

---
GitHub: https://github.com/NixOS/nixpkgs/pull/65794
base-commit: c64c5a3be81163ec304d06ff5aad6bcdf3e309ff

From: "bbenoist" <bbenoist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mkpasswd: Update to 5.0.26
Date: Fri, 20 Sep 2013 08:46:56 +0000
Message-ID: <993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/993
X-GitHub-Login: bbenoist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The previous version (5.0.26) has been removed from the debian ftp.
As the source URL is now down, our own hydra (not hydra.nixos.org) failed to build the package.
This problem will occur again in the future since I only updated the URL without relying on a "more stable" alternative.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/993
base-commit: 8f73cdeac2f407a48a46cf802ec81e35f87a87ad

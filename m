From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Annotate option-set options with the file in which they are declared.
Date: Fri, 29 Aug 2014 12:54:35 +0000
Message-ID: <3856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3856
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This modification improves NixOS manual by listing in which file, each
submodule option is declared.  This solve the issue that files are not
reported when looking at options such as `fileSystems.<name?>.neededForBoot`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3856
base-commit: 476b94a34dbdc37379e7f3d6fb1dd02d1d2852b5

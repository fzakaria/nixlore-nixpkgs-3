From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pythonPackages.nipy: add matplotlib as a dependency
Date: Fri, 24 Jun 2016 19:05:22 +0000
Message-ID: <16480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16480
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While Matplotlib is listed as an "optional" dependency, it's imported in a number of places, often without any error handling, so it seems better to make it required.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/16480
base-commit: 59c7eb60254431f1d2f7df550065100ccd852a0c

From: "blueyed" <blueyed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] TBD: fetchgit: use non-default option values in name
Date: Sat, 07 Mar 2015 23:34:50 +0000
Message-ID: <6704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6704
X-GitHub-Login: blueyed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This appends "+dotgit" for leaveDotGit and "-sm" for !fetchSubmodules.

Fixes https://github.com/NixOS/nixpkgs/issues/6700.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6704
base-commit: 9395a4c645530d17e21b76f46384954d2417a668

From: "ts468" <ts468@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Add: nix-template-rpm: Script to generate templates of nix expressions from RPM .spec files
Date: Fri, 02 Jan 2015 12:28:09 +0000
Message-ID: <5527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5527
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A small python script that reads RPM .spec files and generates nix expression templates from them.

The script is not perfect, but proved useful when porting a large number of RPM packages.

USAGE: See "nix-template-rpm --help"

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5527
base-commit: 4b8728b0a2189ee49c288ba81fae5aa70d9f3194

From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] Various changes and fixes with the general aim to support netbooting NixOS
Date: Fri, 13 Jun 2014 00:22:28 +0000
Message-ID: <2920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2920
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

by serving NixOS images from a NixOS machine to anything supporting PXE.

The described concept works alright, but the main piece of code is far from being ready for the general public (ugly hacks), but I got tired of rebasing and stashing these changes.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2920
base-commit: 0e9741df81063ba6c007023ee7295f6dcd409170

From: "ericbmerritt" <ericbmerritt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/40] Ocaml enhancements
Date: Tue, 12 May 2015 12:58:06 +0000
Message-ID: <7823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7823
X-GitHub-Login: ericbmerritt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds several ocaml packages to the system, and fixes/refactors a couple. In general the commits go in dependency order. 

I added a commit to upgrade the default ocaml to 4.02.1. Its been out quite a while and is stable. However, this is potentially quite a big change and may have unintended consequences.  So at the maintainers request I will drop it. 

On OSX this requires #7732 to build.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7823
base-commit: 38bf7f94d03b7d86d7e0157845cb6302506d1fde

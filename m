From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/bash: use simple prompt for dumb terminals
Date: Wed, 14 Oct 2015 15:28:46 +0000
Message-ID: <10390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10390
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes connecting to NixOS hosts with Tramp (Emacs' SSH plugin), possibly other software that expects dumbed-down prompts on `TERM=dumb`. I _think_ that Arch Linux and possibly Fedora already do this because I had no trouble connecting to such hosts in the past.

cc @edolstra @domenkozar

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10390
base-commit: b5498df30754116c628ef9cfcb8dc77af827e4ed

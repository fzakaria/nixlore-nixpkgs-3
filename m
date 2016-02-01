From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] closure-size: move ncurses utilities to $out
Date: Mon, 01 Feb 2016 14:32:04 +0000
Message-ID: <12746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12746
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All the programs provided by ncurses were being installed to the $dev
output, but several of them are intended for runtime use, e.g. to
operate on the running terminal. These user-facing programs are moved to
the $bin output.

/cc @vcunat

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12746
base-commit: 394ffcb3e5a89690588319eb995d3e066a1f2f89

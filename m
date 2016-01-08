From: "svend" <svend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] emacs-pdf-tools: Move packages to packageRequires
Date: Fri, 08 Jan 2016 22:20:04 +0000
Message-ID: <12252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12252
X-GitHub-Login: svend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Move the Emacs packages to packageRequires so that they get installed.

Before:

$ ls ~/.nix-profile/share/emacs/site-lisp/elpa
pdf-tools-0.70

After:

$ ls ~/.nix-profile/share/emacs/site-lisp/elpa
let-alist-1.0.4  pdf-tools-0.70  tablist-0.70

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12252
base-commit: cc51d6bc8777f6946df8219bad40f1b184f7bab5

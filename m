From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos manual: segment into pages
Date: Sat, 24 Jun 2017 10:14:03 +0000
Message-ID: <26810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26810
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At the moment we have one unnavigable large page.
This pull request puts each chapter into a separate file.
The idea solution would be to have a navigation side-bar were only
first-level chapters are shown (or even a page search like sphinx).
However docbook seems to be too inflexible to do that.

Is there a way to get nicer looking templates like the guix manual has?
https://www.gnu.org/software/guix/manual/guix.html

**Update** the template used on the website would be already enough.

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/26810
base-commit: 5e2de6d846e7e7f88378b730936b07f2fb410e0a

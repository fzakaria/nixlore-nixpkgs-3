From: "matthew-piziak" <matthew-piziak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rec-mode
Date: Wed, 29 Jan 2020 02:14:29 +0000
Message-ID: <78742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78742
X-GitHub-Login: matthew-piziak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

The [main page for GNU Recutils](https://www.gnu.org/software/recutils/) advertises an advanced Emacs mode with the following features:
- Navigation mode and editing mode.
- Field folding.
- Visual edition of fields driven by types.
- User manual.

…as well as Org mode integration:
- Read data from recfiles into a table in an org-mode buffer in Emacs.
- Publish the resulting data.

Unfortunately `rec-mode.el` and `ob-rec.el` are not provided in the `recutils` package provided by
nixpkgs. They should be in `recutils/share/recutils/etc/`, but the only file there is `FSD.rec`. See
source linked below.

**Metadata**

* homepage URL: https://www.gnu.org/software/recutils/
* source URL: http://ftp.gnu.org/gnu/recutils/
* license: GPL 3+
* platforms: Unix

---
GitHub: https://github.com/NixOS/nixpkgs/issues/78742

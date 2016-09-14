From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] emacs-modes: add upstream tramp
Date: Wed, 14 Sep 2016 19:41:48 +0000
Message-ID: <18602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18602
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I kept running into http://emacs.stackexchange.com/questions/21026/tramp-recreates-dev-null-as-a-regular-file

This should be fixed in more recent versions of tramp, unfortunately tramp in emacs 24.5 is still shipped with the bug.

I added it as an emacs package, to be used in `emacsWithPackages`, we might consider making it standard, though.
###### Things done
- Built on platform(s)
  - [x] NixOS
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/18602
base-commit: 5ea6d5fa726ec6a443310afc6167e05789eaae66

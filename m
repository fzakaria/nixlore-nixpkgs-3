From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] systemd-vconsole-setup: remove workaround
Date: Tue, 19 Sep 2017 21:08:45 +0000
Message-ID: <29576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29576
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
It's no longer needed since systemd-vconsole-setup enumerates all ttys until it finds a suitable one since systemd v234. The workaround did not work with gdm.

Should fix #22470

CC @abbradar 

###### Things done
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
- [x] Tested whether running `systemd-vconsole-setup` without any arguments works with gdm
---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/29576
base-commit: 6c74ee68b9d985a9a5b26eb9e6ee1bfc06283bee

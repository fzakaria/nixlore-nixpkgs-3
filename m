From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] btfs: 2.9 -> 2.10
Date: Wed, 29 Jun 2016 17:46:54 +0000
Message-ID: <16603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16603
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

libtorrent version 1.1.0 introduced breaking changes and btfs build was failing.
This updates btfs to 2.10 using the latest compatible version of libtorrent (1.0.9)
###### Things done
- [x] Tested using sandboxing
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [x] Tested execution of all binary files
- [x] Tested compilation of all pkgs that depend on this change using (none)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/16603
base-commit: 0967b0d303dc6fc297c25ec4885b7dd944f3bea3

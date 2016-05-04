From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] unclutter: switch to user service and add options
Date: Wed, 04 May 2016 19:51:07 +0000
Message-ID: <15228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15228
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done
- [x] Tested in a NixOS vm
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

Unclutter has the same problem of redshift (issue #14882) so this will run it as a user service.
I haven't tested every option (`excluded` in particular) but the arguments seem ok.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15228
base-commit: 0bc713f817e08234a931d1cfee10f908e33dcb88

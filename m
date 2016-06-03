From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] runit: fix closure size
Date: Fri, 03 Jun 2016 09:49:10 +0000
Message-ID: <15950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15950
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
###### Things done
- Built on platform(s)
  - [x] NixOS
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

the fixup phase was missing, so it depended on gcc and a few others, this drops the closure from 146mb to 20mb

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15950
base-commit: cedfeda2a12d55655c341c6d3b986b7ae8a6fe2f

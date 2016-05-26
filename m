From: "ChrisJefferson" <ChrisJefferson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] p7zip: Fix darwin build
Date: Thu, 26 May 2016 09:06:34 +0000
Message-ID: <15715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15715
X-GitHub-Login: ChrisJefferson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Due to p7zip moving a mac-specific Makefile, building broke on Darwin. This fixes it.
###### Things done
- Built on platform(s)
  - [ ] NixOS
  - [X ] OS X
  - [ ] Linux
- [X ] Tested execution of all binary files (usually in `./result/bin/`)
- [ X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15715
base-commit: 6d16979d7a77ece345be8d7a877f8af78a8360c7

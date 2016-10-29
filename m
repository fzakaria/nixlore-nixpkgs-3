From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos: fix minimal-kernel override mechanism
Date: Sat, 29 Oct 2016 12:45:48 +0000
Message-ID: <19970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19970
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

After [patch](https://github.com/NixOS/nixpkgs/commit/da36847d925058fd86f027b64cc712c57be11ad8) for pull request #15095 was applied, [this](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/testing/minimal-kernel.nix#L16) code should be fixed. This PR is a first try to fix the issue.

Also this PR fixes kernel configuration parameter duplication issue in `configfile`.
###### Things done
- Built on platform(s)
  - [x] Linux
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/19970
base-commit: 88c16a63c6e4355f1e7f78e1727f19a1c8eabee0

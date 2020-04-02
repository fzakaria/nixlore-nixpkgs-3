From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: llvmPackages and llvmPackages_latest are outdated
Date: Thu, 02 Apr 2020 11:34:47 +0000
Message-ID: <84099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84099
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Update: Current progress

- `llvmPackages`: #85151
- `llvmPackages_latest`: #84096

## Issue description

- `llvmPackages` still points to LLVM 7, while version 10 is already out now.
- `llvmPackages_latest` could/should be bumped to LLVM 10, as #83350 is merged now.

cc:
- Maintainers: @lovek323 @7c6f434c @dtzWill
- Recent PRs: @DieGoldeneEnte @ggreif

Note: This is optional and I'm not familiar with the process here, but to me it seems like it would be a good time to bump both aliases, if someone has time for it (noticed this while reviewing the LLVM 10 backport).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/84099

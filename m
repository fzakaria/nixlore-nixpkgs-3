From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] stdenv: symlink propagated docs
Date: Mon, 06 Aug 2018 15:42:57 +0000
Message-ID: <44558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44558
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This sidesteps the original problem of #43547 as suggested by @Infinisil in https://github.com/NixOS/nixpkgs/issues/43547#issuecomment-405701974 and @dezgeg in https://github.com/NixOS/nixpkgs/pull/44516#issuecomment-410670228.

###### Things done

- [X] stdenv-linux builds.

###### Things not done

- Please try building stdenv on darwin.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/44558
base-commit: 05daf390b3a2d391d8990cb647e2ab3ab6487cf3

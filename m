From: "dredozubov" <dredozubov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "mass-replace deprecated usage of find -perm (Fixes #9044)"
Date: Wed, 02 Sep 2015 11:44:06 +0000
Message-ID: <9603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9603
X-GitHub-Login: dredozubov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes find unusable on darwin, breaking most of the builds.

This reverts commit 862900e42e00dbc83215def6df1091f5129a8930.

see #9044

[https://reviewable.io/review_button.png](https://reviewable.io/reviews/nixos/nixpkgs/9603)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9603
base-commit: bd84ebaa1e0359f41350e053ed24592b169b5714

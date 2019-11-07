From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Fix allowUnfreePredicate example following the introduction of pname.
Date: Thu, 07 Nov 2019 14:50:36 +0000
Message-ID: <72981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72981
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The introduction of `pname` (making `name` optional) apparently broke the example code provided in the documentation (tested with package `skype` which only defines a `pname` and no `name`). This change fixes it. Note that if specifying a `pname` became compulsory, we could further simplify the example.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/72981
base-commit: b937c4c734afffe5cf7bf83d1f85e861b7a8c68c

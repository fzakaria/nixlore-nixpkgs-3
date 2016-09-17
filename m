From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/1]_Revert_"nixos/pam:_clean_up_generated_files_(no_fun?= =?utf-8?q?ctional_change)_(#=E2=80=A6?=
Date: Sat, 17 Sep 2016 21:47:38 +0000
Message-ID: <18710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18710
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor There are multiple test regressions caused by 1010271c63f503113c0e8337977610ea783880ec, so I am reverting it. You may resubmit it if you fix all the failing tests. @aszlig fixed one in e85e51d41f0f3be40490b0de9a76f20f3685659c; that may give you a template to fix the others.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/18710
base-commit: 32352638ece25645b15bb613e9fa4142ad46b9f1

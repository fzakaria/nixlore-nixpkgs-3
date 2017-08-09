From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cc-wrapper: Fix support for qtbase-setup-hook
Date: Wed, 09 Aug 2017 09:19:33 +0000
Message-ID: <28065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28065
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Revert https://github.com/NixOS/nixpkgs/pull/27657#issuecomment-318161946 due to https://github.com/NixOS/nixpkgs/pull/28021#issuecomment-321045542.

I have confirmed that this fixes build of `qjackctl`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/28065
base-commit: 7a6d4f47105379ab2638779aa30250de9e132023

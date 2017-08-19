From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] Backport google-chrome and chromium to release-17.03
Date: Sat, 19 Aug 2017 04:41:53 +0000
Message-ID: <28389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28389
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Issue #25880 

###### Things done
- built pkgs.google-chrome on NixOS

This probably needs some more testing, and I haven't built chromium with it yet.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/28389
base-commit: 28e8894a89835c0381e568a868d4353c6bf0ac29

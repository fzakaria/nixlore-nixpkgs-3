From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rtl8723bs: 6918e9b2ff29 -> 2016-04-11, fix build against 4.7
Date: Mon, 29 Aug 2016 00:23:52 +0000
Message-ID: <18073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18073
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream
https://github.com/hadess/rtl8723bs/commit/e71a5fc58c3a1092805c69e7bccb5ab2f6da38f9
adds linux 4.7 support; all subsequent commits are error fixes so we
bump to current HEAD for good measure.

Built against linux and linux_latest.

cc @elitak

---
GitHub: https://github.com/NixOS/nixpkgs/pull/18073
base-commit: 4076f4d376c2deeba094add5bea8ebc477604924

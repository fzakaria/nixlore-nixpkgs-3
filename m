From: "paraseba" <paraseba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] openssl: upgrade to 1.0.1m
Date: Fri, 20 Mar 2015 05:47:53 +0000
Message-ID: <6906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6906
X-GitHub-Login: paraseba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a critical security update, see
https://www.openssl.org/news/secadv_20150319.txt

It will fail patching for kfreebsd, I don't know how to test it and the patch
is not trivial

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6906
base-commit: 9b41cf0281974ad92f8bb97f0b2a5a84e92a01ed

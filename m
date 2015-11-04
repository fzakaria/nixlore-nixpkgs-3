From: "adnelson" <adnelson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] skip broken pandas test when on python 3.5
Date: Wed, 04 Nov 2015 16:23:13 +0000
Message-ID: <10826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10826
X-GitHub-Login: adnelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pandas was failing to build with python 3.5; I searched around and found an [open ticket for pandas `0.17.0`](https://github.com/pydata/pandas/issues/11112). This change fixes builds on my machine (14.12.732.bc4f185 (Caterpillar))

@7c6f434c @FRidh

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10826
base-commit: 90cc190db2b37aca0ce57de42e7af19aee51dc4c

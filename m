From: "svend" <svend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ipmitool: Fix build on darwin
Date: Wed, 18 Nov 2015 18:32:23 +0000
Message-ID: <11131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11131
X-GitHub-Login: svend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

s6_addr16 is not available on Mac OS X.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11131
base-commit: e9c31d9368eae4070800a22400af731e51ca26ae

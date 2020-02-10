From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] glibc, openssl: unbreak cross eval (with minor caveats)
Date: Mon, 10 Feb 2020 15:04:39 +0000
Message-ID: <79738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79738
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's certainly better to have those two caveats than not evaluate.
Both seem rather niche.  Unfortunately I failed to find a better way.
I started testing builds of several cross variants; all seem OK.

Fixes https://github.com/NixOS/nixpkgs/issues/79610 (with minor caveats)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/79738
base-commit: 60fadaa7932c49ca7a815e38c2a0d7de372b2883

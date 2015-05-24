From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fetchurl: allow adding meta info; fetchFrom*: add meta.homepage
Date: Sun, 24 May 2015 14:28:42 +0000
Message-ID: <7973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7973
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The point of this is to be able to do `meta.homepage = src.meta.homepage;`
instead of the usual copy-paste for the packages that are hosted
on these hosting services.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7973
base-commit: ee1f140d402c1647069ae996ccc176255c10bc23

From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] doc/meta.xml: don't encourage users to add a meta.version attribute
Date: Tue, 05 Jan 2016 11:39:35 +0000
Message-ID: <12156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12156
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That attribute is completely redundant since it just duplicates information from "name".

Cc: @7c6f434c who added that section in e39b1f4ec8740e7dd34185c38464db5ac814eed5.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12156
base-commit: f4b2c3d51001aeef107bf33ba065d322e2c243c5

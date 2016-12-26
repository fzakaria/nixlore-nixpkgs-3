From: "spacekitteh" <spacekitteh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cjdns should use nixpkgs's nodejs for building, rather than its own copy in source.
Date: Mon, 26 Dec 2016 03:40:13 +0000
Message-ID: <21421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21421
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This way we don't have to build the damn thing twice. Plus, for grsec, it only has to be fixed once instead of twice!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21421

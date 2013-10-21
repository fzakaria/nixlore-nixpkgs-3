From: "ocharles" <ocharles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] services.redshift: New service
Date: Mon, 21 Oct 2013 16:11:28 +0000
Message-ID: <1106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1106
X-GitHub-Login: ocharles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The certainly does the job for me, but it might need a little more polishing. For example - should it depend on `display-manager`? Should it even run with systemd? What about the hard-coding of `DISPLAY`? These are questions I am unable to answer, so hopefully someone can help me.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1106
base-commit: 351c9e310d04e38ae87e0e37ab82de61b319d043

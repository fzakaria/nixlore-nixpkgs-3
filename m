From: "ArdaXi" <ArdaXi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] tahoelafs: 1.10.0 -> 1.10.2
Date: Mon, 28 Dec 2015 20:46:19 +0000
Message-ID: <12004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12004
X-GitHub-Login: ArdaXi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This resolves #9586

Had to bump quite a fair number of packages, I don't think it broke much but I'm not entirely sure how to check other than open the PR and wait for the test.

There's a comment about bumping twisted causing carbon to break, but carbon seems to run fine with this.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12004
base-commit: 35780cc1546c12786f01c28112445d08a4c1eef1

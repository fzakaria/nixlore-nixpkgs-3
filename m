From: "markus1189" <markus1189@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] searx: disable check phase
Date: Thu, 21 Dec 2017 11:17:31 +0000
Message-ID: <32933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32933
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests need at least one python packages `splinter` that does not
yet exist in nixpkgs, so I disabled them

Related #32244

---
GitHub: https://github.com/NixOS/nixpkgs/pull/32933
base-commit: f1da7924254c545d0b29189d0ae6398302d6c553

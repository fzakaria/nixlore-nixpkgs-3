From: "cillianderoiste" <cillianderoiste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Revert jack2 to release v1.9.10
Date: Thu, 03 Sep 2015 12:26:58 +0000
Message-ID: <9635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9635
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As discussed in #9470, this reverts jack2 from a git snapshot to the current stable release and includes a patch (from debian) to fix compilation with gcc5.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9635
base-commit: ecd873ddb0433d055cf4503aa4c5761e413a559b

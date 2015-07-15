From: "bcarrell" <bcarrell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cassandra: init at 1.2.19
Date: Wed, 15 Jul 2015 16:07:29 +0000
Message-ID: <8843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8843
X-GitHub-Login: bcarrell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cassandra 1.2 is currently not available (only 2+), so I made an attempt at packaging it.  Disclaimer:  I'm entirely new at this.

The expression is nearly entirely cloned from the 2.0+ versions, but it appears to work fine for 1.2 as well.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8843
base-commit: 2926f3aa2c18549b8ce895b4056d48598d78d0ac

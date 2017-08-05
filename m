From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Fish config fix
Date: Sat, 05 Aug 2017 20:28:52 +0000
Message-ID: <27971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27971
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The `fish_config` tool was broken because it depends on python.

- [x] tested manually by sourcing
- [x] added a test that ensures the tool will create the initial redirect page

The indentation changes in the second commit.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/27971
base-commit: e66c85d1962faa99d323eb8980ddbec16dbd98a3

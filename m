From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tree-wide: fix malformed meta.maintainers
Date: Sun, 18 Aug 2019 19:19:44 +0000
Message-ID: <66842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66842
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

These packages stood out while processing packages.json.gz,
where the maintainers field of some packages wasn't the expected list of sets,
but a nested list, or a string.

###### Notify maintainers

cc @sterfield @1000101

---
GitHub: https://github.com/NixOS/nixpkgs/pull/66842
base-commit: ec3b4dd684b396d6e09ff8ea04d709f38b51a4e2

From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/tests/kafka: fix and refactor tests
Date: Sat, 12 May 2018 00:39:11 +0000
Message-ID: <40390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40390
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The tests for Apache Kafka 0.9, 0.10, 0.11, and 1.0 always failed for i686-linux and sometimes failed for x86_64-linux on Hydra.

- Refactor into single file for all versions
- Improve timing, prevent non-deterministic failures
- Fix tests for i686-linux

---
GitHub: https://github.com/NixOS/nixpkgs/pull/40390
base-commit: 6a96dc041727859cd36a861d37c8b68d26c41933

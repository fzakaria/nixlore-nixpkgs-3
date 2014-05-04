From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haskell-wreq: disable check phase, it requires network
Date: Sun, 04 May 2014 19:38:48 +0000
Message-ID: <2501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2501
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Phases generally do not have access to the internet, so the tests for wreq fail.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2501
base-commit: 834679ddab2a6be07d19524fbc1d47216ed1e4c8

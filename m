From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bazel: Log test errors to stderr during checkPhase
Date: Tue, 28 Feb 2017 00:25:25 +0000
Message-ID: <23255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23255
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise it's difficult or impossible to retrieve them, particularly from a hydra build.

Related to #23074

---
GitHub: https://github.com/NixOS/nixpkgs/pull/23255
base-commit: df202fdeb876161b6acd1f6575c2cfbc4b457c0a

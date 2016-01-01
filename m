From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] go1.5: Fix Darwin build by disabling a broken test
Date: Fri, 01 Jan 2016 23:33:44 +0000
Message-ID: <12075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12075
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TestNohup appears to work on Darwin if the test suite is running
attached to a terminal, but not when Nix runs it.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12075
base-commit: 92a0140ff83d4622861b0cdbfafe0295ae1afcda

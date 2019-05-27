From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] build-support/writers: actually run checks
Date: Mon, 27 May 2019 11:25:28 +0000
Message-ID: <62112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62112
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
actually run the check phase of the nix-writers. This is currently only implemented for writePython{2,3}

---
GitHub: https://github.com/NixOS/nixpkgs/pull/62112
base-commit: 2a56ea3593aa0702a61313572c2211ef947f4d1f

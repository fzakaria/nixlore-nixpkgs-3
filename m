From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] xclip: add revision to fetchsvn
Date: Tue, 16 Feb 2016 17:50:30 +0000
Message-ID: <13045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13045
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It didn't have a specified revision, and the repository advanced to revision 87 in the meanwhile, breaking the fetchsvn.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13045
base-commit: 1c8a21dfad61b52dce047551b05daf7434428f20

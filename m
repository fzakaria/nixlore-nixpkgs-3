From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] matrix-synapse service: add missing `$`
Date: Tue, 29 Nov 2016 20:18:10 +0000
Message-ID: <20801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20801
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To fix the configuration file generated for Matrix Synapse. As-is the generated configuration file will include the line literally.

This issue only affects the stable branch since the master branch fixed this as part of a larger refactoring.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/20801
base-commit: 1158a29e0bb187e52a4ee69c5dc59274ea4112f1

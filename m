From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Major update mesa and bump llvm forward
Date: Wed, 30 Sep 2015 23:20:10 +0000
Message-ID: <10162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10162
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pushes mesa to 11.0.x, a major release implementing OpenGL 4.1 features and also pushes us forward to the latest llvm now that mesa can support it. I've tested basic functionality and built my environment against this change but it needs more testing. We should assign a hydra job to this branch and make sure it works.

cc @vcunat

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10162
base-commit: e7bb9e102323f79832c2e0553b98651a582368c9

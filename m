From: "spwhitt" <spwhitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Fix impurity in OpenEXR + IlmBase
Date: Tue, 31 Mar 2015 05:32:07 +0000
Message-ID: <7101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7101
X-GitHub-Login: spwhitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was cauing a build failure on Darwin for me, but obviously it's liable
to cause trouble on any non-NixOS system.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7101
base-commit: 9fc4c556202222cd3e533b95ab75e46fab9bba68

From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pkgs/haskellPackages: add nativeBuildInputs to shell env
Date: Tue, 08 Aug 2017 06:48:30 +0000
Message-ID: <28033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28033
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When in an env, the user normally wants to do a manual (incremental) build,
build tools are needed.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/28033
base-commit: 739b4b42e634c9b1004c4f6332281bcf53c196f5

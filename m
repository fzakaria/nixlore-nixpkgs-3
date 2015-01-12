From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haskellng: Fix amazonka-core on 7.8
Date: Mon, 12 Jan 2015 20:15:23 +0000
Message-ID: <5735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5735
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Required adding a flag to the generic builder to build Setup.hs with
core packages even if there is an override in buildInputs, to break
circular dependencies.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5735
base-commit: 757071af5bd1bf2563748be38f6248d0effa5fcc

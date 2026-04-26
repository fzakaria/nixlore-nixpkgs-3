From: "repparw" <ubritos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] task-master-ai: 0.25.1 -> 0.43.1
Date: Sun, 26 Apr 2026 16:56:13 +0000
Message-ID: <513740.patch.4335c48c6d4b@nixpkgs.nixlore.dev>
In-Reply-To: <513740@nixpkgs.nixlore.dev>
References: <513740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513740/commits/4335c48c6d4b217c26662c6a4b525d6c9c361599
X-GitHub-Login: repparw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260426165613.2Y8rM0R4w5FAXkfgWA0IrtjpcabcASWExYC3IikkGe0@z>

Preserve the Darwin broken flag from current nixpkgs.

Assisted-by: ChatGPT (GPT-6)
---
 .../ta/task-master-ai/package-lock.json       | 12168 ++++++++++++++++
 pkgs/by-name/ta/task-master-ai/package.nix    |    38 +-
 2 files changed, 12189 insertions(+), 17 deletions(-)
 create mode 100644 pkgs/by-name/ta/task-master-ai/package-lock.json

[nixlore: this patch is 433676 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/by-name/ta/task-master-ai/package-lock.json b/pkgs/by-name/ta/task-master-ai/package-lock.json
diff --git a/pkgs/by-name/ta/task-master-ai/package.nix b/pkgs/by-name/ta/task-master-ai/package.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/4335c48c6d4b217c26662c6a4b525d6c9c361599.patch

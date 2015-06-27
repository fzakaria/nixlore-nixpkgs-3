From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] crackxls: Fix build on staging
Date: Sat, 27 Jun 2015 20:39:19 +0000
Message-ID: <8530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8530
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

$out doesn't exist by default, so need to use 'mkdir -p'. More #7524.

While at it, patch out some evil optimization flags.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8530
base-commit: f9046a1878f63864e0b52b94b955adade1df541b

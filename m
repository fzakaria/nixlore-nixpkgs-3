From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Fix riemann-health service (backport to release-16.09)
Date: Thu, 20 Oct 2016 20:26:08 +0000
Message-ID: <19735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19735
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cherry-picking #19262 into 16.09.

Fixes one of the health metrics that doesn't work due to not having `ps` available.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/19735
base-commit: 2eac61e5db79783a571b4be2f26b73172f5db3c0

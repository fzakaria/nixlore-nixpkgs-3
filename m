From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] containers: simplify env var definition
Date: Mon, 26 Nov 2018 21:23:29 +0000
Message-ID: <51085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51085
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also clear up the misleading comment: This env var isn't root-specific, it's needed for all users.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/51085
base-commit: 284c3edbc80db94ab62e54d0302152af8839056e

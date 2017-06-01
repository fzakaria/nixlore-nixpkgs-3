From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] inkscape: patch python interpreter for extension code
Date: Thu, 01 Jun 2017 04:57:17 +0000
Message-ID: <26293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26293
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously python extension scripts didn’t work because the interpreter name is hardcoded in the source file.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/26293
base-commit: 634f5f0d0f680b820484baa04ff94c23786df97b

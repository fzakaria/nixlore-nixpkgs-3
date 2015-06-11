From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pandas: Update to 0.16.1
Date: Thu, 11 Jun 2015 14:24:09 +0000
Message-ID: <8288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8288
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that I could remove the line-switching hack because
the problem has been fixed upstream:

https://github.com/fvia/pandas/commit/09a7a69e116

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8288
base-commit: af5472a739e8afba0b2e2b238396dc4c94e9134c

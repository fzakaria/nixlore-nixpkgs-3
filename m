From: "ericbmerritt" <ericbmerritt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libev: Resolve build problem on OSX 10.9.5
Date: Wed, 06 May 2015 17:35:58 +0000
Message-ID: <7732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7732
X-GitHub-Login: ericbmerritt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At least on OSX 10.9.5 libev relies on some gnu99 specific
keywords. Explicitly setting that flag in the CFLAGS variable solves
the problem.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7732
base-commit: e50afd12b7647921a18336add9fd81e8798b3d6d

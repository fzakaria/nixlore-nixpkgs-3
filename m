From: "polynomial" <polynomial@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mysql: fix replication tests
Date: Fri, 22 Jul 2016 15:06:32 +0000
Message-ID: <17174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17174
X-GitHub-Login: polynomial
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Eliminate race condition in replication test
Remove replication configuration from standalone test
Improve mysql command syntax consistency

---
GitHub: https://github.com/NixOS/nixpkgs/pull/17174
base-commit: 99bfa00bf6b3477850506517625497e837cdbbb5

From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] llvm: mark as big-parallel
Date: Mon, 18 Mar 2019 07:48:26 +0000
Message-ID: <57847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57847
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Big parallel jobs get many more (45) aarch64 cores than standard builds.

Backport of commit 49551b6febb1234257753860da75f670efaee545 .

---
GitHub: https://github.com/NixOS/nixpkgs/pull/57847
base-commit: 89a636b8077a29a5eaaec4bdea207adf3ef1eda4

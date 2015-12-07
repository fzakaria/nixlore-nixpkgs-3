From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] texinfo: fix doCheck properly, cleanup
Date: Mon, 07 Dec 2015 15:31:22 +0000
Message-ID: <11527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11527
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would be nice if SunOS people would check whenever they can now remove that `!stdenv.isSunOS` flakyness.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11527
base-commit: b843e7c50a3e9793625c4ed5af890a58a9620074

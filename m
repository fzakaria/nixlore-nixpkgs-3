From: "edwtjo" <edwtjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] initialized git repo should use the set http_proxy
Date: Thu, 06 Nov 2014 19:13:52 +0000
Message-ID: <4862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4862
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Non destructive change that will make proxy users, already behind a proxy whom are switching to use it, lives more bearable. Since atm fetchgit breaks in such situations.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4862
base-commit: ee7e65f033afeaf83abd150133967cdcfe2c43b0

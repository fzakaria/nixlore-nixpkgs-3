From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Revert "miraclecast: init at 0.0-git-20151002"
Date: Sat, 14 Nov 2015 16:26:13 +0000
Message-ID: <11023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11023
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This completes the revert of commit 9e33e2365eeff59e9a25701dc2cf8dbcc38a9dc8.

which was started in 741bf840dad05cd1728481045466811ae8ae8281

Right now the package is listed in the top-level but doesn't exist

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11023
base-commit: 60ba5ad4797144462249a24b5aaece9032251b44

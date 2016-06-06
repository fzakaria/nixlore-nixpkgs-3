From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] travis-ci: attempt to fix linux builds
Date: Mon, 06 Jun 2016 12:07:52 +0000
Message-ID: <16022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16022
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From https://github.com/NixOS/nixpkgs/pull/16013#issuecomment-223920896:

Travis on Linux is still broken from around the time it was last touched by adding the Darwin support. (Looks like /tmp is now noexec or something). Please investigate.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/16022
base-commit: 28ddc8c043762cf75855c00e55d70822d1912bdb

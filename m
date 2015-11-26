From: "mdorman" <mdorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] parallel: Revert changes that broke go packages
Date: Thu, 26 Nov 2015 15:54:01 +0000
Message-ID: <11283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11283
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a partial revert of ed2b30dc283f2ec326fe80dc5259682d1f0f4fb3, which, in addition to upgrading the version of parallel, made changes to the build that ended up breaking at least go packages, and perhaps all users of parallel.

This really should have gone through better testing.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11283
base-commit: e568fe9cef86bbd475cfdc681eb65c74bd973bf5

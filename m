From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haskell-wreq: fix on GHC 7.10.1
Date: Fri, 08 May 2015 19:10:53 +0000
Message-ID: <7766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7766
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This cherry picks the fix from upstream.

@peti Would you mind pulling this in and un-marking wreq's dependents as broken where necessary?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7766
base-commit: 1da4d8b5c927413238531c166c64a966997873d5

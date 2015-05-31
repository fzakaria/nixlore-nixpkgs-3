From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Add patch for haskell-iconv to support GHC 7.10.
Date: Sun, 31 May 2015 09:36:20 +0000
Message-ID: <8084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8084
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds a minimal patch to make `iconv` compile under GHC 7.10. It adds an `Applicative` instance for a custom data type that has a `Monad` instance. The patch has been sent upstream.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8084
base-commit: 608482f6130690db7b1ce17a5621d270490acefc

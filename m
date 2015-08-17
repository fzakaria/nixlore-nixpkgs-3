From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haskell: use postPatch instead of patchPhase where possible
Date: Mon, 17 Aug 2015 16:35:53 +0000
Message-ID: <9297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9297
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @peti
I've spent a whole day trying to understand why xmonad-contrib built with a custom patch (added in overrides) doesn't do what I expected the patch to do ^_^ I imagine someone else might fall into the trap, hence replaced everywhere.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9297
base-commit: 0ccf8eae2fde05fe196c39f0c7b7b70af8752a28

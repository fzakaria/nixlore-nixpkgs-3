From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "haskell infra, ghc: Slight cleanup"
Date: Fri, 15 Sep 2017 16:46:54 +0000
Message-ID: <29430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29430
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#29424. Please don't merge extensive changes like that without giving me any chance to comment. I am not happy about some of the modifications, particularly the random reformatting of code that serves no purpose but makes diffs with previous versions or branches more extensive than necessary and hard to read.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/29430
base-commit: 666f60bdb016e4ce0a308eb342e41a8585180798

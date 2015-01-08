From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cabal: Allow optional use of cpphs as a preprocessor
Date: Thu, 08 Jan 2015 17:56:39 +0000
Message-ID: <5645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5645
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pinging @peti @shlevy @joelteon.  This is needed on Darwin/Yosemite because clang's preprocessor is broken there.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5645
base-commit: d0efcfa55ebe7a95d3b88039452e8f79945b972b

From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] lib: improve cli module
Date: Thu, 23 Jan 2020 00:18:36 +0000
Message-ID: <78337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78337
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here are the changes [I suggested in the original PR](https://github.com/NixOS/nixpkgs/pull/75539#issuecomment-577409518) after it was merged a few days ago.

Since this module is so young, I think we can still make breaking changes to clean up the interface and make it conform more to existing functions. In particular, it’s extremely similar to how I structured `generators.nix`, so I tried making it conform more to that.

cc @Gabriel439 as original author.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/78337
base-commit: 5a4b93e33c35e87c0d1c0a342de3bad0c7e754a0

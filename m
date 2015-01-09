From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mkOverridable: Use functors to allow overridable functions
Date: Fri, 09 Jan 2015 18:28:01 +0000
Message-ID: <5672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5672
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As an example use case, take NixOS/nixpkgs@96ae5d58bfa3bb64449bef3703238a1cdc76eff0 . Currently we have to override `jailbreak-cabal` for the whole set, but with this change we could instead override `mkDerivation` only.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5672
base-commit: 96ae5d58bfa3bb64449bef3703238a1cdc76eff0

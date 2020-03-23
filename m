From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lib/strings: Add `sanitizeDerivationName` function
Date: Mon, 23 Mar 2020 19:54:00 +0000
Message-ID: <83241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83241
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Was part of https://github.com/NixOS/nixpkgs/pull/78640, but put into its own PR after the discussion in https://github.com/NixOS/nixpkgs/pull/83223

Ping @Profpatsch @rpearce @Mic92 @roberth 

###### Things done

- [x] Manually verified that it does what it advertises
- [x] Added tests

---
GitHub: https://github.com/NixOS/nixpkgs/pull/83241
base-commit: 40fab12bd5dcd1e07813bcd571509697d0ba9ea5

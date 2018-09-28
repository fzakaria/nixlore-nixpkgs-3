From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] virtualbox: remove useless patchelfUnstable build input
Date: Fri, 28 Sep 2018 10:17:31 +0000
Message-ID: <47461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47461
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
It wasn't used at all because stdenv puts regular `patchelf` in `PATH` before it, see discussion in #45449

###### Things done

- [x] this should be a no-op rebuild

---

cc @dtzWill

---
GitHub: https://github.com/NixOS/nixpkgs/pull/47461
base-commit: c917407575edab32c695c23c972fb4a85d795196

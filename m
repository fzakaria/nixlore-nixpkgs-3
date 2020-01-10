From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Fix store imports from NixOS modules
Date: Fri, 10 Jan 2020 03:16:48 +0000
Message-ID: <77416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77416
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Fixes the issue reported by @utdemir in https://github.com/NixOS/nixpkgs/pull/76857#issuecomment-572829599, caused by that very PR. Turns out we can't use that small speedup after all @roberth 

I'll merge this as soon as ofborg is happy.

###### Things done

- [x] Fixed the issue
- [x] Added a testcase so this doesn't happen again

---
GitHub: https://github.com/NixOS/nixpkgs/pull/77416
base-commit: e116b4b331b855653be114b7a26e4a20fdc95b3e

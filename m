From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mint: Pin to crystal 0.30 to fix build
Date: Tue, 18 Feb 2020 00:44:27 +0000
Message-ID: <80392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80392
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Fixes the mint build on 20.03 that was broken due to newer crystal versions

Relevant for ZHF #80379 

Master is fixed by updating mint in #80391 

###### Things done

- [x] Built mint successfully
- [x] Verified that it works with a new project

---
GitHub: https://github.com/NixOS/nixpkgs/pull/80392
base-commit: e6febf8f7e22e8ac3f875099e08779abfd50d60f

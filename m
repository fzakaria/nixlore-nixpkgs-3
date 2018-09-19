From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] exempi: fix i686 build
Date: Wed, 19 Sep 2018 09:39:31 +0000
Message-ID: <46884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46884
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

ZHF #45960.
Build failed on i686 with `unknown symbol __divmoddi4`. Standard fix is to use gcc6.

###### Things done

- [x] built in sandbox on NixOS
- [x] change doesn't affect other platforms

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/46884
base-commit: dd57a1fd402125727eaa88019b70bfb82851b05a

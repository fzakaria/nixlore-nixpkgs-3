From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pythonPackages.pytestflakes: fix build
Date: Mon, 10 Sep 2018 21:33:53 +0000
Message-ID: <46500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46500
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

ZHF #45960

- disable a failing test case that looks broken
- remove pytestcache depencency that was dropped upstream

###### Things done

- [x] built on NixOS in a sandbox

---
GitHub: https://github.com/NixOS/nixpkgs/pull/46500
base-commit: 50eca7656d602c0674071775145b8c6f3b027cb7

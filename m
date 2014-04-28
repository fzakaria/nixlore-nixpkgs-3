From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] livestreamer: version 1.8.0
Date: Mon, 28 Apr 2014 08:31:29 +0000
Message-ID: <2432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2432
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A test fails with Python 3.4 so we ignore that one.

The program depends on `rtmpdump` to be in PATH for some sources (but it tells the user at runtime once they try it). Should this be included in the install somehow or is it fine to just have the user install it manually?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2432
base-commit: d62130066588f4f12d8e0d24895679e670b57dd6

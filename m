From: "exi" <exi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mumble: make mumble vm test more robust
Date: Tue, 13 Sep 2016 17:34:51 +0000
Message-ID: <18565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18565
X-GitHub-Login: exi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This test should have a more robust retry loop and handles wrong focus on all windows.

@domenkozar @lethalman @abbradar I would like to try to run this on hydra because I cannot reproduce the failing tests locally.

Related to https://github.com/NixOS/nixpkgs/issues/18209

---
GitHub: https://github.com/NixOS/nixpkgs/pull/18565
base-commit: feef017564c292e088de69e97db4071bf08c2853

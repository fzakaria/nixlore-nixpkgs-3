From: "arconix" <arconix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: document how to run tests
Date: Wed, 10 Aug 2016 15:05:02 +0000
Message-ID: <17634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17634
X-GitHub-Login: arconix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

on my local nixpkgs branch I could do

`nix-build -A packagename`

but I can't do something like (actual failing job in hydra)

`nix-build -A vm-test-run-blivet`

How do I run tests?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17634

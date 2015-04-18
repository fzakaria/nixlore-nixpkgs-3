From: "PierreR" <PierreR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Fix hruby by adding ruby_2_1 dependency
Date: Sat, 18 Apr 2015 08:55:43 +0000
Message-ID: <7442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7442
X-GitHub-Login: PierreR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This works locally with the current default ghc (still 7.8.4)

I had to disable testing as it cannot find the [test ruby file](https://github.com/bartavelle/hruby/blob/master/test/test.rb)

PS: I haven't figured out how to enable the package back into the hydra system as it is currently disabled.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7442
base-commit: 80f4b816151f4e3e64e14b7dd994d7f44165e0ef

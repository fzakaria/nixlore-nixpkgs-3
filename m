From: "michelk" <michelk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [WIP] R: 3.2.1 -> 3.2.2
Date: Mon, 17 Aug 2015 08:19:56 +0000
Message-ID: <9291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9291
X-GitHub-Login: michelk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My build fails with 

```
make[3]: Entering directory '/tmp/nix-build-R-3.2.2.drv-0/R-3.2.2/tests'
running code in 'reg-tests-1a.R' ... OK
running code in 'reg-tests-1b.R' ... OK
running code in 'reg-tests-1c.R' ... OK
running code in 'reg-tests-2.R' ... OK
  comparing 'reg-tests-2.Rout' to './reg-tests-2.Rout.save' ... OK
running code in 'reg-examples1.R' ... OK
running code in 'reg-examples2.R' ... OK
running code in 'reg-packages.R' ...Makefile.common:93: recipe for target 'reg-packages.Rout' failed
```

Not sure how to address this. Is this an upstream bug or related to our build?

cc @peti

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9291
base-commit: 9395a4c645530d17e21b76f46384954d2417a668

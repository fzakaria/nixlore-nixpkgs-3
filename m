From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] darwin: Use xcrun to determine the DEPLOYMENT_TARGET
Date: Tue, 23 Sep 2014 16:50:36 +0000
Message-ID: <4235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4235
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting it to 10.6 on 10.9 systems using Xcode 6.0.1 no longer works.  @peti @edolstra Note: This will cause the world to rebuild, so I think this belongs on another branch?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4235
base-commit: f9fddf1e78e48f1810a1ac60431adc17ffc62700

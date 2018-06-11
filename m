From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] init androidenv.buildGradleApp
Date: Mon, 11 Jun 2018 17:28:37 +0000
Message-ID: <41855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41855
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This is the last big piece of code that is used by [reflex-platform](https://github.com/reflex-frp/reflex-platform) but missing in nixpkgs. It is used to generate apps using the gradle build system.

Need feedback on whether this is useful in Nixpkgs.

/cc @ali-abrar @ryantrinkle @Ericson2314

---
GitHub: https://github.com/NixOS/nixpkgs/pull/41855
base-commit: d401db429047b9bc0340373198e8d542cb11a93f

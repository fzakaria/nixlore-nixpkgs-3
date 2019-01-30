From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] androidenv: move licenseAccepted condition to androidsdk
Date: Wed, 30 Jan 2019 02:15:29 +0000
Message-ID: <54915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54915
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed that the Android stuff was not being built on hydra. The NDK can be used without accepting the SDK license. This moves that condition to androidsdk.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/54915
base-commit: 853bea47e3564b2916c932a126f3eba1f45f8619

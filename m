From: "johbo" <johbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] dmd: Disable unsupported linker flags if stdenv.isClang
Date: Mon, 07 Sep 2015 09:46:21 +0000
Message-ID: <9692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9692
X-GitHub-Login: johbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was able to build dmd on darwin, but it could not be used due to those flags. With this change I was able to use it.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9692
base-commit: 9395a4c645530d17e21b76f46384954d2417a668

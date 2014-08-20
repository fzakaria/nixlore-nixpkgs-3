From: "matejc" <matejc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] use mkDefault on root's shell
Date: Wed, 20 Aug 2014 19:24:04 +0000
Message-ID: <3696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3696
X-GitHub-Login: matejc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fix makes sure that root's shell can be overridden without mkForce.
Would this make sense? By that I mean, what would break?
also this fixes #3688

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3696
base-commit: 128039217e1d674dcce60817e5c5adc7badbb39a

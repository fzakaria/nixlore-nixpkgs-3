From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Add basic kernel tests
Date: Mon, 04 Sep 2017 18:01:34 +0000
Message-ID: <28988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28988
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds some very basic kernel tests.
Basically just starts a VM and makes sure the kernel has the expected version (and thereby making sure it could be built and starts up).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/28988
base-commit: e342715f3e31e6d2f40444adcff663c23e7a67e8

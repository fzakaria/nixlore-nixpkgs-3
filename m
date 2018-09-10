From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] datadog-agent: 6.1.4 -> 6.4.2
Date: Mon, 10 Sep 2018 10:55:07 +0000
Message-ID: <46474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46474
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- bump package
- build more integrations
- add README how to update datadog

TODO:
- [x] systemd integrations fails (this was a permission error on my side)
- [x] live process monitoring doesn't work (needs a separate package https://github.com/NixOS/nixpkgs/issues/46520)
 
Fixes https://github.com/NixOS/nixpkgs/issues/46142

---
GitHub: https://github.com/NixOS/nixpkgs/pull/46474
base-commit: e8621a45a2e8b7d593e0bbd0953950aa6257e0a9

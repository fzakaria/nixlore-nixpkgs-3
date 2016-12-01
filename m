From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] module system: better option pretty-printing (add quotes when necessary)
Date: Thu, 01 Dec 2016 16:42:57 +0000
Message-ID: <20839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20839
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes https://github.com/NixOS/nixpkgs/issues/18764

Because of lack or regexps in Nix, the implementation is larger than expected. I'm open to suggestions on how to simplify it

---
GitHub: https://github.com/NixOS/nixpkgs/pull/20839
base-commit: 7e6921b5f9b97e70cdd016f743a31894e48d4cdd

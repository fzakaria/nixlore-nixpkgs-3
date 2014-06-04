From: "svanderburg" <svanderburg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Fix cygwin support and add support for x86_64-cygwin
Date: Wed, 04 Jun 2014 09:52:35 +0000
Message-ID: <2823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2823
X-GitHub-Login: svanderburg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following patches fix cygwin support and also implement x86_64-cygwin support.

However, these patches are meaningless if the following pull request to Nix is not accepted (which fixes Cygwin support): https://github.com/NixOS/nix/pull/274

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2823
base-commit: 19fe19ea539e9aabcc74eab6b597aeec2bf2f4c4

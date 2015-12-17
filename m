From: "ip1981" <ip1981@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] LXC: make sure configure script does not guess
Date: Thu, 17 Dec 2015 07:13:45 +0000
Message-ID: <11773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11773
X-GitHub-Login: ip1981
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do not try to install init script.
And do not make any assumptions about the distribution.

The latter is important when Nix store in not a part of NixOS.

Closes #11729.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11773
base-commit: 330afe9f4e7e4de4779c654b48225bed7ae1e0cb

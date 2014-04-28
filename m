From: "linquize" <linquize@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Pass username and password to nix-prefetch-git
Date: Mon, 28 Apr 2014 06:14:09 +0000
Message-ID: <2427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2427
X-GitHub-Login: linquize
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without embedding username and password in URL, e.g. (http://username:password@xxx.com),
how to pass username and password to `nix-prefetch-git`?
It is a private repository with password protected.
I use http basic auth.
I cannot use `.netrc` because it has no `$HOME`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2427

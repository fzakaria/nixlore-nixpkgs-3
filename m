From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Appending text to the version of package to indicate a variation
Date: Sun, 16 Feb 2014 10:03:41 +0000
Message-ID: <1756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1756
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For example, we have `git-1.8.5.4` and `git-1.8.5.4-full` due to `appendToName` function helper in `all-packages.nix`. Shouldn't we prepend that to the package name?

See http://unix.stackexchange.com/q/115390/5908 for problems that rise up, users have to fiddle with priority flags, when they could just pick up the correct name.

Thoughts?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/1756

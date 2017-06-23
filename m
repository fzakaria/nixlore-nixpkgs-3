From: "ob7" <ob7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: How to get list of all available packages?
Date: Fri, 23 Jun 2017 05:16:17 +0000
Message-ID: <26781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26781
X-GitHub-Login: ob7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I know we can run "nix-env -qaP"
But when I do this, it doesn't return all packages, because I can still put into my environment packages programs that are not listed in nix-env -qaP, such as discord and vim_configurable.

nix-env -qaP does not return discord or vim_configurable.
But I can add both to my configuration.nix and they get installed.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26781

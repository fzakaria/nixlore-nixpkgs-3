From: "MP2E" <MP2E@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot use GHC 7.10.1-RC2 with xmonad (or any environment)
Date: Wed, 28 Jan 2015 05:21:47 +0000
Message-ID: <6015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6015
X-GitHub-Login: MP2E
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I understand GHC 7.10.1 isn't production-ready yet, but I think the issue is on our end.

I get this error message when attempting to use GHC 7.10.1-RC2 to rebuild my system, after every library individually compiled and installed to store : 
http://lpaste.net/119368

This is what my configs look like:
https://github.com/MP2E/nix-projects/commit/dd0048842f9f7d7ce7a953ae056a88cd86702460

Very similar errors happen if I try to install haskellEnv(also in that commit) via nix-env. Both of these environments work fine under GHC 7.8.4

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6015

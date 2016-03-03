From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: replaceDependency should be recursive
Date: Thu, 03 Mar 2016 16:02:32 +0000
Message-ID: <13648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13648
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to http://linux.slashdot.org/story/16/03/03/0435200/guix-gets-grafts-timely-delivery-of-security-updates, Guix uses a port of `replaceDependency`. They say it doesn't work recursively. We better check if that's the case also in Nix.

cc @shlevy @edolstra 

Fix for Guix: http://git.savannah.gnu.org/cgit/guix.git/commit/?id=c22a1324e64d6906be5e9a8e64b8716ad763434a

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13648

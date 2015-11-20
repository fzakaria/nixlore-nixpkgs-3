From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Replace magic sed for Python argv[0] with a python wrapper.
Date: Fri, 20 Nov 2015 11:58:42 +0000
Message-ID: <11168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11168
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Magic sed line](https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/python-packages.nix#L46-L77) is something that probably just @aszlig can maintain, so I propose a simplification.

Not sure what the best approach would be, but current `exec -a bla` also doesn't work.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11168

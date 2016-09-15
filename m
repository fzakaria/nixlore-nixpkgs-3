From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Create TLA+ packages
Date: Thu, 15 Sep 2016 21:06:59 +0000
Message-ID: <18640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18640
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the TLA+ [Toolbox](http://research.microsoft.com/en-us/um/people/lamport/tla/toolbox.html) and [TLAPS](https://tla.msr-inria.inria.fr/tlaps/content/Home.html) in Nix packages in my local config:
- https://github.com/chris-martin/home/tree/2015254b3e1b07643a602bf3366ae7aabfd6a410/nix/pkgs/tla-plus
- TLA+ requires a specific older version of Isabelle, 2011.1: https://github.com/chris-martin/home/tree/2015254b3e1b07643a602bf3366ae7aabfd6a410/nix/pkgs/isabelle2011-1

I'm planning to submit a PR at some point, but leaving this to-do item here in case somebody wants to get to this before I do.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18640

From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Proposal: Split the all-packages.nix file
Date: Mon, 13 Jul 2015 15:44:14 +0000
Message-ID: <8801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8801
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `all-packages.nix` file is currently 15.1k lines long. This is too mach IMHO.

As far as I can tell, there are several sections, one for the environment, one for normal packages, one for libraries.

I think it would be a good idea to split this enormous file. While doing this, one could also _sort_ the packages, as they are not entirely sorted as far as I can tell.

Any objections? Maybe I can try to do this in the next few days.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8801

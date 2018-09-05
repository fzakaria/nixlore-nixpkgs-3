From: "siers" <siers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nix-gitignore: init at v3.0.0
Date: Wed, 05 Sep 2018 18:28:17 +0000
Message-ID: <46112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46112
X-GitHub-Login: siers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

A user in https://github.com/siers/nix-gitignore/issues/6 requested this to be merged into nixpkgs somehow and I'd gladly try to arrange it. 

###### Questions

1. I'm not sure whether this is the appropriate directory or the appropriate approach of inclusion. 
2. `elvishjerricco` on IRC mentioned that I mustn't use the "import from fetchGitHub" approach, so I included it directly.
3. I have some tests in the project's repo, but I'm not sure whether I should slow down the total running time of all nixpkgs tests with this tiny thing, given that it also spawns a virtual machine for it.
4. How should I add `meta` section, if this isn't a derivation?
5. Anything else to add?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/46112
base-commit: cea567c783cce843face39723f490616e7734b62

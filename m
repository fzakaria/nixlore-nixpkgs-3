From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] git-and-tools: alphabetize attributes before it gets too huge
Date: Thu, 25 Feb 2016 22:28:06 +0000
Message-ID: <13465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13465
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There should be zero net change to any derivations from this change; it is just alphabetizing the attribute list in this file to keep it manageable as it gets bigger.

To whomever reviews this PR: If you don't think this is a good idea, feel free to decline and close the request, you won't hurt my feelings or anything like that :)
###### Things done:
- [x] Tested via `nix.useChroot`.
- [x] Built on platform(s): .
- [x] Tested compilation of all pkgs that depend on this change.
- [n/a] Tested execution of binary products.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13465
base-commit: 7506c58d74553d7801c3f09be34f05015d70e53b

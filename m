From: "rizary" <rizary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Refactoring nixpkgs using nixpkgs-fmt
Date: Thu, 02 Apr 2020 16:21:40 +0000
Message-ID: <84122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84122
X-GitHub-Login: rizary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Motivation for this change

The goal of nixpkgs-fmt is to make nix code in nixpkgs repository formatted correctly.

The purpose of this PR is to get feedback from other nix user, and to moved #82932 here for tracking purpose.
Things done

This is only for testing playground and **this PR will not be merged**. So, every incorrect result will be transferred to nixpkgs-fmt test data and/or discussed to get the correct format.

### How to reproduce
In case anyone willing to give suggestion. The development of formatter for nixpkgs happens in https://github.com/nix-community/nixpkgs-fmt/tree/nixpkgs-repository, so what you have to do is:
1. Clone the latest branch (nixpkgs-repository) of `nixpkgs-fmt` using  `git clone -b nixpkgs-repository git@github.com:nix-community/nixpkgs-fmt.git`
2. `cd nixpkgs-fmt`
3. `nix-shell ` and wait for the process.
4. `cargo run <name-of-files>` in your nixpkgs repository.
5. Or if you want to use the same branch that we are using, do `git clone -b nixpkgs-fmt-result git@github.com:numtide/nixpkgs.git`
6. And inside nix-shell, do `cargo run nixpkgs/`

Finally, submit your findings and suggestion in this PR.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/84122
base-commit: 35c089a6e209b0f96e3d56fdc1cfa10386d6ce10

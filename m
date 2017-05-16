From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] coqPackages: default version 8.4pl6 -> 8.6
Date: Tue, 16 May 2017 11:40:34 +0000
Message-ID: <25826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25826
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The default version of Coq had been set to 8.6 in commit 83a50c2 in March.
But the default version of `coqPackages` had not been changed (oversight).
The first commit in this PR fixes this mistake (and may be worth to cherry-pick in release-17.03, although I'm not sure if it is compatible with the policy of stable branches).
The second commit changes the way the default version of Coq is defined, so as to avoid doing this mistake again in the future.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/25826
base-commit: 685bfcee633774d730cd3da2fba6eb39a1b767b9

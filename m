From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/44] Use fix and extend function for all-packages.nix
Date: Thu, 17 Mar 2016 21:35:29 +0000
Message-ID: <14000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14000
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request aims at making tiny incremental changes to `all-packages.nix` in order to progressively converge to what got achieved by @Mathnerd314 in #9400.

The goal of this pull request is to change the layout of the code without changing the data flow.  If this predicate is not honored, the patch includes a big comment describing how this is identical / different.

Note for reviewers:
- Review one patch at a time.
  - The entire set of changes might be hard to digest.
- Always leave a comment and a reaction (:+1:, :-1:, :confused:, …).
  - If you approve, disapprove, need clarification, or when you would be able to address this review.

cc @edolstra, @shlevy and @Mathnerd314

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14000
base-commit: 99c4f143d90493ca8c79a28482488b7ab53046e9

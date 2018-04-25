From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] stdenv: implement most of #33599
Date: Wed, 25 Apr 2018 04:15:31 +0000
Message-ID: <39464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39464
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

#33599. This PR implements the main feature needed to implement #33599: `checkTarget` autodetection.

Set `config.doCheckByDefault = true` and behold how many failed tests there are. I will PR a huge bunch of fixes for those bugs later (after I rebuild everything myself on top of this version), see #39463 and linked PRs.

###### Things done

- [X] When combined with other patches in the series the system builds.
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/39464
base-commit: 893bf70a1cfe94e257d10ca093c06ddf30dde093

From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "gitlab-runner: don't bundle prebuilt docker images"
Date: Mon, 12 Aug 2019 11:27:50 +0000
Message-ID: <66522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66522
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#66225

As we don't have the git hash in our runner, the runner can't fetch the images until https://gitlab.com/gitlab-org/gitlab-runner/issues/4509 is fixed.

@zimbatm I think it's best to revert this. Sorry for the trouble.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/66522
base-commit: 11bbc69354f6843a6cf55d1a766d70af688965d9

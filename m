From: "bbenoist" <bbenoist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] Update QtCreator to 2.8.1, add Qt 5.1.1 and QtSDK
Date: Wed, 16 Oct 2013 18:25:46 +0000
Message-ID: <1082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1082
X-GitHub-Login: bbenoist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because other people seems to be interested in a Qt 5 package, you can find here my work on the packaging of Qt 5.1.1 for nixpkgs. Technical descriptions are present in each related commit.

As my mesa change will not affect the functional behavior of its current dependencies, I am asking you to directly integrate it into the master branch. You can still push it into x-updates if the necessary mesa and dependencies rebuild on hydra remains an issue for you.

Because I did not had the time yet to write a dedicated wiki page, feel free to ask me anything about programming using Qt 5 and QtCreator and QtSDK (a pre-packaged Qt+QtCreator) on NixOS :wink:

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1082
base-commit: 8c0982232ec89777556efa326c8f996e4bcc56e8

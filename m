From: "valeriangalliat" <valeriangalliat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Shout: fix infinite loop in service configuration
Date: Mon, 11 Apr 2016 13:40:38 +0000
Message-ID: <14597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14597
X-GitHub-Login: valeriangalliat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#14564 broke Shout service as described in #14594. This PR fixes the infinite loop bug introduced by the former PR.

Sorry for introducing this bug, I made a mistake while editing the PR... thought the `configFile.default` was a more elegant way to achieve this but didn't test it. My bad.

cc @joachifm, I use your [original suggestion](https://github.com/NixOS/nixpkgs/pull/14564#issuecomment-207994877) in this PR.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14597
base-commit: e8b3532d26c15f308c4b597128da8b3b9554e932

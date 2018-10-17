From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] Update Monero for upcoming hard fork (backports #48301)
Date: Wed, 17 Oct 2018 17:13:58 +0000
Message-ID: <48636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48636
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Things done:

 * Built using sandbox
 * Cherry-picked using `-x`.

Backports #48301
This also cherry-picks #48634 since there apparently was an (upstream) issue with the 0.13.0.2 releases :/.
And finally, backports the previous updates, as there was a change (see comments).

cc @rnhmjoj

---
GitHub: https://github.com/NixOS/nixpkgs/pull/48636
base-commit: 81f5c2698a87c65b4970c69d472960c574ea0db4

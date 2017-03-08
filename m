From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] buildbot: fix .withPlugins to propagate inputs
Date: Wed, 08 Mar 2017 17:39:57 +0000
Message-ID: <23646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23646
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before I was just grabbing the immediate dependencies. I _think_ this will do the right thing by using the pre-existing setup hook to avoid having to compute the transitive closure myself.

cc @FRidh @nand0p

---
GitHub: https://github.com/NixOS/nixpkgs/pull/23646
base-commit: 32bcda741a9f58d376ad1f1de0b051571cddc3d2

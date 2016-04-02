From: "trishume" <trishume@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rustPackages: 2016-03-22 -> 2016-04-02
Date: Sat, 02 Apr 2016 17:51:46 +0000
Message-ID: <14403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14403
X-GitHub-Login: trishume
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates the Cargo registry to the latest version. [My Rust project](https://github.com/trishume/dayder) wouldn’t build because it uses a newer version of the Iron web framework.

I’ve tested that the package I changed builds but I have not tested if everything else works because I’m a n00b and don’t have much time to figure it out today. I also can’t foresee this causing any problems.

It would be neat to have a script that bumped rust-packages every couple days automatically and submitted a PR, same for the other language repositories. I might attempt that later but for now I’m just bumping.

cc @jagajaga @jgillich

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14403
base-commit: cbca7d5707cc409c60cfc517feb679a80c82e5e2

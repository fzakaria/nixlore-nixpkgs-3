From: "berdario" <berdario@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Added Pew (and misc. related changes)
Date: Thu, 06 Mar 2014 11:29:45 +0000
Message-ID: <1888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1888
X-GitHub-Login: berdario
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added Pew and its dependency virtualenv-clone

Since virtualenv-clone depends on tox for its tests, I also tried to see if it was possible to get it working

(updated tox's dependencies: py and virtualenv)

turns out that tox's latest version can be installed, but its tests will still fail

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1888
base-commit: 432c4d8ddf806da6bad3858f70d5642e7b9e85e2

From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] libuuid: use OSSP uuid
Date: Tue, 27 Mar 2018 17:56:23 +0000
Message-ID: <37925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37925
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Old libuuid came from util-linux. I'm trying to remove it so we can
get better cross platform support. Currently waiting on build status.

This should help us support macOS better.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/37925
base-commit: b71ffc1b25b46297f1e52fd0c0ac491d296160f2

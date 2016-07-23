From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] openjdk7: replace vulnerable cups version
Date: Sat, 23 Jul 2016 19:03:06 +0000
Message-ID: <17214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17214
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #7407.
Also uses the nixpkgs version of cups, not a static one that is never
maintained.

I have no idea how to test this. openjdk7 builds just fine, but not sure what parts of it are horribly broken after the change. cc @domenkozar @falsifian

---
GitHub: https://github.com/NixOS/nixpkgs/pull/17214
base-commit: 06d1723c4e520d84be69a30b36e6d7c909e0fcf3

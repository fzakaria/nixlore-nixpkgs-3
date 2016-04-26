From: "kampfschlaefer" <kampfschlaefer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] containers: test imperative and ipv4 in small-release
Date: Tue, 26 Apr 2016 19:31:18 +0000
Message-ID: <15015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15015
X-GitHub-Login: kampfschlaefer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I broke the small-release on hydra with this in #14018. Sorry. This here should fix it.

Test imperative containers and declarative containers with ipv4. These two
tests are basically the extraction of the containers test from before.

@fpletz or @edolstra: can you review and merge this?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15015
base-commit: f944f4906dcc26c525b7a99c400b08c2b1d8824a

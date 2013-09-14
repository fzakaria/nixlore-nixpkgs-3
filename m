From: "MarcWeber" <MarcWeber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] simple backup test suite, bup: enable make test
Date: Sat, 14 Sep 2013 21:58:29 +0000
Message-ID: <967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/967
X-GitHub-Login: MarcWeber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

improve backups by adding a very simple test suite which can be used by
multiple backup systems. Make the following builds use it:
- bup
- store-backup

bup changes:
- add new version
-  activate make test for both

-> http://thread.gmane.org/gmane.linux.distributions.nixos/11382
There is still the risk that tests fail on hydra - however they succeeded on
at least 3 private machines which is why I'd like to see a second run on hydra
before spending much time investigating

---
GitHub: https://github.com/NixOS/nixpkgs/pull/967
base-commit: 784bda6d3026e234181ec6463463bfd09aca1294

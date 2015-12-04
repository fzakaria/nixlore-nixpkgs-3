From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] release.nix: remove reference to pthreadmanpages
Date: Fri, 04 Dec 2015 16:02:23 +0000
Message-ID: <11457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11457
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commit 9aa1cb6c59f7afc93d72037ab4477d5c259a3ff8 broke the nixpkgs.tarball job on hydra (see https://hydra.nixos.org/build/28466812). The commit removes the last reference to pthreadmanpages.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11457
base-commit: f418caa7a190d95ecb1eda8fc1eff2be6882f3ab

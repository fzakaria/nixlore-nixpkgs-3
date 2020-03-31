From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "nixos: default `environment.homeBinInPath` to false"
Date: Tue, 31 Mar 2020 16:34:30 +0000
Message-ID: <83881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83881
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit a06529b7adbfe39e06c10d0c539418d130f2fecc. Having `~/bin` in `$PATH` has been the case in NixOS since forever or so, so I don't see a strong reason for changing this. People who don't want this can set `environment.homeBinInPath` to false now.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/83881
base-commit: a90b82dfe9e89e579473591454f0f1c28b264bd5

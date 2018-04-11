From: "themoritz" <themoritz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Expose/Enable cabal's `--jobs` flag
Date: Wed, 11 Apr 2018 11:24:01 +0000
Message-ID: <38764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38764
X-GitHub-Login: themoritz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Cabal has a flag `--jobs` that enables concurrent build of modules that don't depend on each other. It would be great to expose that in the build configuration. Not sure though if it should be enabled by default.

cc @shlevy @peti

---
GitHub: https://github.com/NixOS/nixpkgs/issues/38764

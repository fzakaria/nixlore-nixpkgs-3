From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] postgresql: running `initdb` from command line now works
Date: Tue, 23 Jul 2019 18:24:57 +0000
Message-ID: <65309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65309
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue was only with NixOS service, `postgresql` installed through
`nix-env` was not affected.

Fixes https://github.com/NixOS/nixpkgs/issues/23655, see test in https://github.com/NixOS/nixpkgs/issues/23655#issuecomment-514323824

---
GitHub: https://github.com/NixOS/nixpkgs/pull/65309
base-commit: b4522d230ee7ddfb99a1b6c3cd09cc91e7f6cd00

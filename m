From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pandoc 2.0.6: broken as of today
Date: Tue, 02 Jan 2018 20:08:15 +0000
Message-ID: <33349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33349
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

After merging `staging` today, `pandoc` no longer builds.
Not sure how to fix, :(.

Building against parent commit of merge (not from staging), 63c1a54257a5cef15b926c0843b3c7557c6f9a24, produces working pandoc.

Hydra log: https://hydra.nixos.org/build/67088120

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33349

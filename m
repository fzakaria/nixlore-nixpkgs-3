From: "pmahoney" <pmahoney@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Fswatch
Date: Sat, 10 Jan 2015 21:31:30 +0000
Message-ID: <5699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5699
X-GitHub-Login: pmahoney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A cross-platform file change monitor with multiple backends

fswatch requires gettext 0.19, but `nixpkgs.gettext` is 0.18; not sure if appropriate to bump that, so I added a separate derivation for 0.19.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5699
base-commit: 0a80cf9e51e247507d431b78ada4511c434df374

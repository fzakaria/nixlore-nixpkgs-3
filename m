From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] VirtualBox: Fix ALSA audio.
Date: Sun, 14 Sep 2014 09:31:56 +0000
Message-ID: <4079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4079
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use a sed replacement to ensure that dynamic loading of libasound works.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4079
base-commit: 28e1d2508436767347dcebc51cf22e5d17a48b8d

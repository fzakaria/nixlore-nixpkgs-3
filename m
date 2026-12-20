From: "ippyaku" <ippyaku@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] helium-bin: init at 0.23.4.1
Date: Sun, 20 Dec 2026 13:54:36 +0000
Message-ID: <605069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605069
X-GitHub-Login: ippyaku
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220135436.Wgx-8i6PRM90fi-4bf_Ch-t5M8Y5_u-444toWNNfsMs@z>

## Description of changes
Add prebuilt binary package `helium-bin` (version 0.23.4.1) for `x86_64-linux` and `aarch64-linux`.

Tested on `x86_64-linux`; `aarch64-linux` source is included with verified hash, though untested on hardware.

Following the discussion in #498572, building Helium from source in Hydra is currently impractical due to Chromium build timeouts, so a `-bin` package in `pkgs/by-name` provides a working alternative.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/605069
base-commit: 3fafc60e63a9402d5141986ea946bfd9cc9ce880

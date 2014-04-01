From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vlc: Build with VDPAU support.
Date: Tue, 01 Apr 2014 21:57:59 +0000
Message-ID: <2096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2096
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes video decode acceleration work properly with NVIDIA drivers. The vaapi-vdpau library is broke and causes a crash every time playback is stopped.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2096
base-commit: 75fb34eb6d5355a156f60ccfb07712c2fa922294

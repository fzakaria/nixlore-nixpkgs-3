From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vlc: fix the two windows issue with qt5
Date: Tue, 12 Apr 2016 08:13:11 +0000
Message-ID: <14615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14615
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My thanks to the folks @ https://forums.opensuse.org/showthread.php/510603-VLC-Opens-2-windows.

Fixes #14610.
@bjornfor, @vcunat: Could you test this?
It works for me over ssh, but this is far from a perfect test environment :-).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14615
base-commit: 2af7b09e06ecda52ab49c99801383611010b0447

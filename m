From: "exi" <exi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] amdapp-sdk: fix build for gcc 5
Date: Tue, 20 Sep 2016 11:54:45 +0000
Message-ID: <18786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18786
X-GitHub-Login: exi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows the amdapp-sdk samples to be build with gcc 5.
This fixes the failing builds 

http://hydra.nixos.org/build/40828779
and
http://hydra.nixos.org/build/40829516

Related to https://github.com/NixOS/nixpkgs/issues/18209

@domenkozar

---
GitHub: https://github.com/NixOS/nixpkgs/pull/18786
base-commit: 4d076b3681050383675ad624b762886c02f02b14

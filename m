From: "svenkeidel" <svenkeidel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] biber: add darwin to platforms of perl dependencies
Date: Wed, 06 Jan 2016 14:40:20 +0000
Message-ID: <12183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12183
X-GitHub-Login: svenkeidel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

I want to use the bibliography tool "biber" on a mac. `nix-build` told me that some perl dependencies are not supported on darwin. I simply added `darwin` to the list of platforms of those libraries. Now it compiles and runs fine.

Best,
Sven

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12183
base-commit: 7672c68ed73a876e306cb04cd80f1c0e4b3c501f

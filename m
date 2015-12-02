From: "FlorentBecker" <FlorentBecker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kcov not working
Date: Wed, 02 Dec 2015 07:30:03 +0000
Message-ID: <11399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11399
X-GitHub-Login: FlorentBecker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The kcov package in nixpkgs is currently broken, as it is unable to find the dwarf debugging sections of executables. See this issue in kcov https://github.com/SimonKagstrom/kcov/issues/123 and notice that the problems happens whether using kcov through nixpkgs, or compiling it by hand on a nixos machine (so fixupPhase is not the culprit).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11399

From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cmake is outdated
Date: Fri, 01 Feb 2019 22:30:17 +0000
Message-ID: <55060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55060
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The current version of `cmake` in `nixpkgs` is 3.12.1 (and there's a PR to bump this to 3.12.2 - https://github.com/NixOS/nixpkgs/pull/54836) but the current version of CMake is 3.13.3. In fact, CMake 3.13.0 came out over 2 months ago. I skimmed the 3.13.0 release notes and nothing jumps out at me as being backwards-incompatible (though I barely know CMake so I could be missing something).

CC @ttuegel @lnl7

---
GitHub: https://github.com/NixOS/nixpkgs/issues/55060

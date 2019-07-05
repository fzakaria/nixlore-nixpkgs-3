From: "luispedro" <luispedro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] hackage2nix: update broken-packages
Date: Fri, 05 Jul 2019 07:11:45 +0000
Message-ID: <64325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64325
X-GitHub-Login: luispedro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

conduit-zstd and conduit-algorithms were marked as broken as they depended on "zstd" which was broken until recently (but is now working).

###### Things done

These packages now build cleanly

- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/64325
base-commit: e3c11d316835c365fd95fb5fa794f18da0b48ec9

From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: perl 5.24.1 fails to build on darwin on staging
Date: Fri, 21 Apr 2017 14:35:20 +0000
Message-ID: <25090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25090
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Perl fails and therefore also Clang it seems.

Commit https://github.com/NixOS/nixpkgs/commit/f78c0329340172aa0819d7a2fdc36b0a8fbb6d2a
Hydra log https://nix-cache.s3.amazonaws.com/log/a7bc859lhc4bd0mmswccxzq7b9xc4jzv-perl-5.24.1.drv

cc @Mic92 and @plumps 
and for Darwin cc @LnL7 @copumpkin 

Issue was also brought up by @vcunat at https://github.com/NixOS/nixpkgs/pull/24832#issuecomment-295133194

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25090

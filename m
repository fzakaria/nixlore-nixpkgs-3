From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] swift: Fix build for glibc 2.30
Date: Fri, 21 Feb 2020 09:10:32 +0000
Message-ID: <80706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80706
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
ZHF #80379, so needs backport

Was broken since https://github.com/NixOS/nixpkgs/pull/66528

Fixes for glibc 2.30 in https://github.com/apple/swift/pull/27288 (well I think this is because of it, not sure, but I needed this to fix the build) and https://github.com/apple/swift-package-manager/pull/2408

Ping @mroi 

###### Things done

- [x] Tested this patch on the release-20.03 branch with a successful build of swift on NixOS

---
GitHub: https://github.com/NixOS/nixpkgs/pull/80706
base-commit: 1ddb140d95c6a1ab914f1d9f3d5169b12074c333

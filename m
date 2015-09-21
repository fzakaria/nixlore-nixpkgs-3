From: "wavewave" <wavewave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ghc-android
Date: Mon, 21 Sep 2015 01:32:03 +0000
Message-ID: <9973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9973
X-GitHub-Login: wavewave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I succeeded in making ghc a cross compiler for android using nix: https://github.com/wavewave/nix-build-ghc-android  
Note that this uses ghc-7.10.2 and android ndk r10c, very up-to-date. Tested with LG G4 phone.
It will be great if ghc-android is well-supported in the official nixpkgs. This issue is a reincarnation of issue #6582

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9973

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: skip flaky os/exec TestExtraFiles
Date: Sat, 15 Sep 2018 21:31:22 +0000
Message-ID: <46706.c421638174@nixpkgs.nixlore.dev>
In-Reply-To: <46706@nixpkgs.nixlore.dev>
References: <46706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46706#issuecomment-421638174
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46706&attempt_id=e3b45b40-f7c8-4279-b647-2c95f06a4bb6)

Attempted: go_1_11

Partial log (click to expand)
```

ALL TESTS PASSED
---
Installed Go for darwin/amd64 in /nix/store/787cijf7bhkw3wwg22kh1g3ylkg0vinj-go-1.11/share/go
Installed commands in /nix/store/787cijf7bhkw3wwg22kh1g3ylkg0vinj-go-1.11/share/go/bin
post-installation fixup
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/787cijf7bhkw3wwg22kh1g3ylkg0vinj-go-1.11/bin
patching script interpreter paths in /nix/store/787cijf7bhkw3wwg22kh1g3ylkg0vinj-go-1.11
/nix/store/787cijf7bhkw3wwg22kh1g3ylkg0vinj-go-1.11
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go_1_10: remove cache artificates (closure size reduction)
Date: Sat, 14 Jul 2018 00:19:41 +0000
Message-ID: <43504.c404984048@nixpkgs.nixlore.dev>
In-Reply-To: <43504@nixpkgs.nixlore.dev>
References: <43504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43504#issuecomment-404984048
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43504&attempt_id=271886a3-8304-4733-a779-fa95ea48a19f)

Attempted: go_1_10

Partial log (click to expand)
```

ALL TESTS PASSED
---
Installed Go for darwin/amd64 in /nix/store/5x4ql4k6akj70qxrchfavgdmcb9s8xy8-go-1.10.3/share/go
Installed commands in /nix/store/5x4ql4k6akj70qxrchfavgdmcb9s8xy8-go-1.10.3/share/go/bin
post-installation fixup
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/5x4ql4k6akj70qxrchfavgdmcb9s8xy8-go-1.10.3/bin
patching script interpreter paths in /nix/store/5x4ql4k6akj70qxrchfavgdmcb9s8xy8-go-1.10.3
/nix/store/5x4ql4k6akj70qxrchfavgdmcb9s8xy8-go-1.10.3
```

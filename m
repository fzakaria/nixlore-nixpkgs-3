From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_1_11: Allow only one of GOARM={5,6,7}
Date: Tue, 04 Sep 2018 09:52:19 +0000
Message-ID: <46031.c418308920@nixpkgs.nixlore.dev>
In-Reply-To: <46031@nixpkgs.nixlore.dev>
References: <46031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46031#issuecomment-418308920
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46031&attempt_id=3dee7236-7bcd-4f21-b875-3ca68cc34142)

Attempted: go_1_11

Partial log (click to expand)
```

ALL TESTS PASSED
---
Installed Go for darwin/amd64 in /nix/store/jj7c5kwmlkrhfvkfckbgh7j3aidrdy5z-go-1.11/share/go
Installed commands in /nix/store/jj7c5kwmlkrhfvkfckbgh7j3aidrdy5z-go-1.11/share/go/bin
post-installation fixup
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/jj7c5kwmlkrhfvkfckbgh7j3aidrdy5z-go-1.11/bin
patching script interpreter paths in /nix/store/jj7c5kwmlkrhfvkfckbgh7j3aidrdy5z-go-1.11
/nix/store/jj7c5kwmlkrhfvkfckbgh7j3aidrdy5z-go-1.11
```

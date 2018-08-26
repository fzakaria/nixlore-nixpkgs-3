From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] go_1_11: init at 1.11 and set as default
Date: Sun, 26 Aug 2018 15:36:19 +0000
Message-ID: <45630.c416047394@nixpkgs.nixlore.dev>
In-Reply-To: <45630@nixpkgs.nixlore.dev>
References: <45630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45630#issuecomment-416047394
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45630&attempt_id=af100483-55af-4ca4-a7a3-d2e52c10a0c9)

Attempted: go_1_11

The following builds were skipped because they don't evaluate on x86_64-darwin: goa, gopherclient

Partial log (click to expand)
```

ALL TESTS PASSED
---
Installed Go for darwin/amd64 in /nix/store/5ldnryj7nf9ai54rz9als5srp0zz9c6j-go-1.11/share/go
Installed commands in /nix/store/5ldnryj7nf9ai54rz9als5srp0zz9c6j-go-1.11/share/go/bin
post-installation fixup
strip is /nix/store/vvbmqsh5ikrxkiwj71dwfbzcwf4bfav8-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/5ldnryj7nf9ai54rz9als5srp0zz9c6j-go-1.11/bin
patching script interpreter paths in /nix/store/5ldnryj7nf9ai54rz9als5srp0zz9c6j-go-1.11
/nix/store/5ldnryj7nf9ai54rz9als5srp0zz9c6j-go-1.11
```

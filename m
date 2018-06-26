From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpfm: 4.10.0 -> 4.10.1
Date: Tue, 26 Jun 2018 05:41:04 +0000
Message-ID: <42489.c400185387@nixpkgs.nixlore.dev>
In-Reply-To: <42489@nixpkgs.nixlore.dev>
References: <42489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42489#issuecomment-400185387
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42489&attempt_id=5cb11858-4645-4bfb-bf87-26a5b99de8dd)

Attempted: rr

Partial log (click to expand)
```
shrinking /nix/store/g5wqgvzh5rjd7vid6ixbk89nbf3w7yk4-rr-5.2.0/bin/rr_exec_stub
cannot find section .dynamic
shrinking /nix/store/g5wqgvzh5rjd7vid6ixbk89nbf3w7yk4-rr-5.2.0/bin/rr
shrinking /nix/store/g5wqgvzh5rjd7vid6ixbk89nbf3w7yk4-rr-5.2.0/lib/rr/librrpreload.so
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/g5wqgvzh5rjd7vid6ixbk89nbf3w7yk4-rr-5.2.0/lib  /nix/store/g5wqgvzh5rjd7vid6ixbk89nbf3w7yk4-rr-5.2.0/bin
patching script interpreter paths in /nix/store/g5wqgvzh5rjd7vid6ixbk89nbf3w7yk4-rr-5.2.0
checking for references to /build in /nix/store/g5wqgvzh5rjd7vid6ixbk89nbf3w7yk4-rr-5.2.0...
cannot find section .dynamic
/nix/store/g5wqgvzh5rjd7vid6ixbk89nbf3w7yk4-rr-5.2.0
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] capnproto: 0.6.1 -> 0.7.0
Date: Sun, 21 Oct 2018 14:37:50 +0000
Message-ID: <46299.c431674256@nixpkgs.nixlore.dev>
In-Reply-To: <46299@nixpkgs.nixlore.dev>
References: <46299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46299#issuecomment-431674256
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46299&attempt_id=89821b92-7510-4947-b829-b64daf801896)

Attempted: capnproto, rr

Partial log (click to expand)
```
cannot find section .dynamic
shrinking /nix/store/ps5jcxgf3pidvi9w4a2b6qzm528yaxyn-rr-5.2.0/bin/rr
shrinking /nix/store/ps5jcxgf3pidvi9w4a2b6qzm528yaxyn-rr-5.2.0/lib/rr/librrpreload.so
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ps5jcxgf3pidvi9w4a2b6qzm528yaxyn-rr-5.2.0/lib  /nix/store/ps5jcxgf3pidvi9w4a2b6qzm528yaxyn-rr-5.2.0/bin
patching script interpreter paths in /nix/store/ps5jcxgf3pidvi9w4a2b6qzm528yaxyn-rr-5.2.0
checking for references to /build in /nix/store/ps5jcxgf3pidvi9w4a2b6qzm528yaxyn-rr-5.2.0...
cannot find section .dynamic
/nix/store/q7j9ak90bflddiydrm3qnqn4qkrf2xg7-capnproto-0.7.0
/nix/store/ps5jcxgf3pidvi9w4a2b6qzm528yaxyn-rr-5.2.0
```

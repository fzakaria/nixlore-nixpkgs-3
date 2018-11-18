From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] socket_wrapper: 1.1.9 -> 1.2.1
Date: Sun, 18 Nov 2018 08:44:19 +0000
Message-ID: <50557.c439676868@nixpkgs.nixlore.dev>
In-Reply-To: <50557@nixpkgs.nixlore.dev>
References: <50557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50557#issuecomment-439676868
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50557&attempt_id=4e4331c9-baf0-4852-9d91-74c8bc3b6033)

Attempted: socket_wrapper

Partial log (click to expand)
```
-- Installing: /nix/store/v16l4djr5wfg4rq14j9gvhklj50ycxxm-socket_wrapper-1.2.1/lib/libsocket_wrapper.0.1.11.dylib
-- Installing: /nix/store/v16l4djr5wfg4rq14j9gvhklj50ycxxm-socket_wrapper-1.2.1/lib/libsocket_wrapper.0.dylib
-- Installing: /nix/store/v16l4djr5wfg4rq14j9gvhklj50ycxxm-socket_wrapper-1.2.1/lib/libsocket_wrapper.dylib
-- Installing: /nix/store/v16l4djr5wfg4rq14j9gvhklj50ycxxm-socket_wrapper-1.2.1/share/man/man1/socket_wrapper.1
post-installation fixup
gzipping man pages under /nix/store/v16l4djr5wfg4rq14j9gvhklj50ycxxm-socket_wrapper-1.2.1/share/man/
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/v16l4djr5wfg4rq14j9gvhklj50ycxxm-socket_wrapper-1.2.1/lib
patching script interpreter paths in /nix/store/v16l4djr5wfg4rq14j9gvhklj50ycxxm-socket_wrapper-1.2.1
/nix/store/v16l4djr5wfg4rq14j9gvhklj50ycxxm-socket_wrapper-1.2.1
```

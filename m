From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qjackctl: 0.5.2 -> 0.5.3
Date: Wed, 08 Aug 2018 10:31:12 +0000
Message-ID: <44704.c411361355@nixpkgs.nixlore.dev>
In-Reply-To: <44704@nixpkgs.nixlore.dev>
References: <44704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44704#issuecomment-411361355
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44704&attempt_id=aa9fd46b-e5b2-4d94-8807-a362804971db)

Attempted: qjackctl

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/dyrwkwzvkzfl77lj3ar67ihdn4pr7pzn-qjackctl-0.5.3
shrinking /nix/store/dyrwkwzvkzfl77lj3ar67ihdn4pr7pzn-qjackctl-0.5.3/bin/qjackctl
gzipping man pages under /nix/store/dyrwkwzvkzfl77lj3ar67ihdn4pr7pzn-qjackctl-0.5.3/share/man/
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dyrwkwzvkzfl77lj3ar67ihdn4pr7pzn-qjackctl-0.5.3/bin
patching script interpreter paths in /nix/store/dyrwkwzvkzfl77lj3ar67ihdn4pr7pzn-qjackctl-0.5.3
checking for references to /build in /nix/store/dyrwkwzvkzfl77lj3ar67ihdn4pr7pzn-qjackctl-0.5.3...
postPatchMkspecs
postPatchMkspecs
/nix/store/dyrwkwzvkzfl77lj3ar67ihdn4pr7pzn-qjackctl-0.5.3
```

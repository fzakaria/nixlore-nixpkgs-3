From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rubber: 1.4 -> 1.5.1
Date: Tue, 13 Nov 2018 19:10:51 +0000
Message-ID: <50320.c438398616@nixpkgs.nixlore.dev>
In-Reply-To: <50320@nixpkgs.nixlore.dev>
References: <50320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50320#issuecomment-438398616
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50320&attempt_id=d81b7601-8afb-49a5-a8fc-6d90e4ed8581)

Attempted: rubber

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/hzzxd6qmdlvz20prfj849nyi9xk134fv-rubber-1.5.1/lib  /nix/store/hzzxd6qmdlvz20prfj849nyi9xk134fv-rubber-1.5.1/bin
patching script interpreter paths in /nix/store/hzzxd6qmdlvz20prfj849nyi9xk134fv-rubber-1.5.1
checking for references to /build in /nix/store/hzzxd6qmdlvz20prfj849nyi9xk134fv-rubber-1.5.1...
wrapping `/nix/store/hzzxd6qmdlvz20prfj849nyi9xk134fv-rubber-1.5.1/bin/rubber'...
wrapping `/nix/store/hzzxd6qmdlvz20prfj849nyi9xk134fv-rubber-1.5.1/bin/rubber-info'...
wrapping `/nix/store/hzzxd6qmdlvz20prfj849nyi9xk134fv-rubber-1.5.1/bin/rubber-pipe'...
running install tests
When a test fails, please remove the tmp directory manually.
OK
/nix/store/hzzxd6qmdlvz20prfj849nyi9xk134fv-rubber-1.5.1
```

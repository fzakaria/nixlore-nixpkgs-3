From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rubber: 1.4 -> 1.5.1
Date: Tue, 13 Nov 2018 19:11:37 +0000
Message-ID: <50320.c438398849@nixpkgs.nixlore.dev>
In-Reply-To: <50320@nixpkgs.nixlore.dev>
References: <50320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50320#issuecomment-438398849
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50320&attempt_id=fee5f37d-ef4f-410c-ab62-d9540f6f900d)

Attempted: rubber

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/vvcz0mkljp96l0jnhasz6ka2wiipc6vd-rubber-1.5.1/lib  /nix/store/vvcz0mkljp96l0jnhasz6ka2wiipc6vd-rubber-1.5.1/bin
patching script interpreter paths in /nix/store/vvcz0mkljp96l0jnhasz6ka2wiipc6vd-rubber-1.5.1
checking for references to /build in /nix/store/vvcz0mkljp96l0jnhasz6ka2wiipc6vd-rubber-1.5.1...
wrapping `/nix/store/vvcz0mkljp96l0jnhasz6ka2wiipc6vd-rubber-1.5.1/bin/rubber'...
wrapping `/nix/store/vvcz0mkljp96l0jnhasz6ka2wiipc6vd-rubber-1.5.1/bin/rubber-pipe'...
wrapping `/nix/store/vvcz0mkljp96l0jnhasz6ka2wiipc6vd-rubber-1.5.1/bin/rubber-info'...
running install tests
When a test fails, please remove the tmp directory manually.
OK
/nix/store/vvcz0mkljp96l0jnhasz6ka2wiipc6vd-rubber-1.5.1
```

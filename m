From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notepadqq: 1.2.0 -> 1.4.8
Date: Sun, 11 Nov 2018 22:58:37 +0000
Message-ID: <50250.c437713399@nixpkgs.nixlore.dev>
In-Reply-To: <50250@nixpkgs.nixlore.dev>
References: <50250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50250#issuecomment-437713399
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50250&attempt_id=82bdfe46-e06d-41d1-aa64-e5f876096139)

Attempted: notepadqq

Partial log (click to expand)
```
shrinking /nix/store/h9shxzhc408p5iwy9nki6k30nlz7pv7i-notepadqq-1.4.8/lib/notepadqq/notepadqq-bin
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/h9shxzhc408p5iwy9nki6k30nlz7pv7i-notepadqq-1.4.8/lib  /nix/store/h9shxzhc408p5iwy9nki6k30nlz7pv7i-notepadqq-1.4.8/bin
patching script interpreter paths in /nix/store/h9shxzhc408p5iwy9nki6k30nlz7pv7i-notepadqq-1.4.8
/nix/store/h9shxzhc408p5iwy9nki6k30nlz7pv7i-notepadqq-1.4.8/bin/notepadqq: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/h9shxzhc408p5iwy9nki6k30nlz7pv7i-notepadqq-1.4.8...
postPatchMkspecs
postPatchMkspecs
postPatchMkspecs
/nix/store/h9shxzhc408p5iwy9nki6k30nlz7pv7i-notepadqq-1.4.8
```

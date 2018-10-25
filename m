From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cairo: 1.15.14 -> 1.16.0
Date: Thu, 25 Oct 2018 15:20:15 +0000
Message-ID: <48734.c433093362@nixpkgs.nixlore.dev>
In-Reply-To: <48734@nixpkgs.nixlore.dev>
References: <48734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48734#issuecomment-433093362
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48734&attempt_id=c196749b-1e22-4a57-8333-3d83b8ec5281)

Attempted: cairo

Partial log (click to expand)
```
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/js18xk7kzq0dp4srg7cnzhxjpqzy9qaz-cairo-1.16.0-dev/lib  /nix/store/js18xk7kzq0dp4srg7cnzhxjpqzy9qaz-cairo-1.16.0-dev/bin
patching script interpreter paths in /nix/store/js18xk7kzq0dp4srg7cnzhxjpqzy9qaz-cairo-1.16.0-dev
/nix/store/js18xk7kzq0dp4srg7cnzhxjpqzy9qaz-cairo-1.16.0-dev/bin/cairo-trace: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/js18xk7kzq0dp4srg7cnzhxjpqzy9qaz-cairo-1.16.0-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/nv7mw84wapvfkwqq6c2v54yfsyflx684-cairo-1.16.0-devdoc
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/nv7mw84wapvfkwqq6c2v54yfsyflx684-cairo-1.16.0-devdoc
checking for references to /build in /nix/store/nv7mw84wapvfkwqq6c2v54yfsyflx684-cairo-1.16.0-devdoc...
/nix/store/ynkgl4b35bpnnadi47m0d3c75c5a1h75-cairo-1.16.0
```

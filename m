From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] breakpointHook: add for debugging failing builds
Date: Thu, 25 Oct 2018 09:12:08 +0000
Message-ID: <42371.c432975338@nixpkgs.nixlore.dev>
In-Reply-To: <42371@nixpkgs.nixlore.dev>
References: <42371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42371#issuecomment-432975338
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42371&attempt_id=ea1a529c-afc2-445e-b482-218126f19029)

Attempted: breakpointHook, cntr

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/xq1kqmcc4k24ng69j42svk4r22rjgd7a-cntr-1.2.0
shrinking /nix/store/xq1kqmcc4k24ng69j42svk4r22rjgd7a-cntr-1.2.0/bin/cntr
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xq1kqmcc4k24ng69j42svk4r22rjgd7a-cntr-1.2.0/bin
patching script interpreter paths in /nix/store/xq1kqmcc4k24ng69j42svk4r22rjgd7a-cntr-1.2.0
checking for references to /build in /nix/store/xq1kqmcc4k24ng69j42svk4r22rjgd7a-cntr-1.2.0...
/nix/store/m8w9695shjg1zbh0frzyy5191f5fvr07-hook
/nix/store/xq1kqmcc4k24ng69j42svk4r22rjgd7a-cntr-1.2.0
```

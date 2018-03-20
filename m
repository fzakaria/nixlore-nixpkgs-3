From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg.libXfixes: 5.0.2 -> 5.0.3
Date: Tue, 20 Mar 2018 20:55:50 +0000
Message-ID: <37488.c374753428@nixpkgs.nixlore.dev>
In-Reply-To: <37488@nixpkgs.nixlore.dev>
References: <37488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37488#issuecomment-374753428
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37488&attempt_id=cb29d1d5-445c-4209-af4c-e3390cac492f)

Attempted: xorg.libXfixes

Partial log (click to expand)
```
post-installation fixup
Patching '/nix/store/f0a2qycmxh062zlny59rl07h0nnsy24p-libXfixes-5.0.3-dev/lib/pkgconfig/xfixes.pc' includedir to output /nix/store/f0a2qycmxh062zlny59rl07h0nnsy24p-libXfixes-5.0.3-dev
gzipping man pages under /nix/store/r591s2xdxmcpsnawdadpc88n52wrvshw-libXfixes-5.0.3/share/man/
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/r591s2xdxmcpsnawdadpc88n52wrvshw-libXfixes-5.0.3/lib
patching script interpreter paths in /nix/store/r591s2xdxmcpsnawdadpc88n52wrvshw-libXfixes-5.0.3
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/f0a2qycmxh062zlny59rl07h0nnsy24p-libXfixes-5.0.3-dev/lib
patching script interpreter paths in /nix/store/f0a2qycmxh062zlny59rl07h0nnsy24p-libXfixes-5.0.3-dev
/nix/store/r591s2xdxmcpsnawdadpc88n52wrvshw-libXfixes-5.0.3
```

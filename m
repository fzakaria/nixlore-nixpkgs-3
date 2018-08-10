From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus: disable tests
Date: Fri, 10 Aug 2018 10:22:07 +0000
Message-ID: <44864.c412042516@nixpkgs.nixlore.dev>
In-Reply-To: <44864@nixpkgs.nixlore.dev>
References: <44864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44864#issuecomment-412042516
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44864&attempt_id=a3a0ef01-ba12-440b-a7a1-d406aa481356)

Attempted: prometheus

Partial log (click to expand)
```
shrinking /nix/store/4mwdycn4lliqsdc12xx4yl5qyk9jl64f-prometheus-1.8.2-bin/bin/promtool
shrinking /nix/store/4mwdycn4lliqsdc12xx4yl5qyk9jl64f-prometheus-1.8.2-bin/bin/storagetool
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4mwdycn4lliqsdc12xx4yl5qyk9jl64f-prometheus-1.8.2-bin/bin
patching script interpreter paths in /nix/store/4mwdycn4lliqsdc12xx4yl5qyk9jl64f-prometheus-1.8.2-bin
checking for references to /build in /nix/store/4mwdycn4lliqsdc12xx4yl5qyk9jl64f-prometheus-1.8.2-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/c74xs1xacixdfwmf0j6nj1gkby4ajxny-prometheus-1.8.2
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/c74xs1xacixdfwmf0j6nj1gkby4ajxny-prometheus-1.8.2
checking for references to /build in /nix/store/c74xs1xacixdfwmf0j6nj1gkby4ajxny-prometheus-1.8.2...
```

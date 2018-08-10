From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus: disable tests
Date: Fri, 10 Aug 2018 10:20:30 +0000
Message-ID: <44864.c412042178@nixpkgs.nixlore.dev>
In-Reply-To: <44864@nixpkgs.nixlore.dev>
References: <44864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44864#issuecomment-412042178
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44864&attempt_id=d86b0a60-12cf-4bfe-87eb-23c4ba95c308)

Attempted: prometheus

Partial log (click to expand)
```
shrinking /nix/store/bm1xkipjpsws1y3snc94b43k0ab2hray-prometheus-1.8.2-bin/bin/promtool
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bm1xkipjpsws1y3snc94b43k0ab2hray-prometheus-1.8.2-bin/bin
patching script interpreter paths in /nix/store/bm1xkipjpsws1y3snc94b43k0ab2hray-prometheus-1.8.2-bin
checking for references to /build in /nix/store/bm1xkipjpsws1y3snc94b43k0ab2hray-prometheus-1.8.2-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/30dzdsrg2zxaw5gsrcx207qqg6gin28j-prometheus-1.8.2
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/30dzdsrg2zxaw5gsrcx207qqg6gin28j-prometheus-1.8.2
checking for references to /build in /nix/store/30dzdsrg2zxaw5gsrcx207qqg6gin28j-prometheus-1.8.2...
/nix/store/bm1xkipjpsws1y3snc94b43k0ab2hray-prometheus-1.8.2-bin
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rush: fix build
Date: Tue, 13 Mar 2018 00:33:22 +0000
Message-ID: <36822.c372507072@nixpkgs.nixlore.dev>
In-Reply-To: <36822@nixpkgs.nixlore.dev>
References: <36822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36822#issuecomment-372507072
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36822&attempt_id=7b0822cf-8316-4164-b322-847ba839cb39)

Attempted: rush

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/6cv5m2ssbfsz9kpnw0l8hp978p9rlrw1-rush-1.8
shrinking /nix/store/6cv5m2ssbfsz9kpnw0l8hp978p9rlrw1-rush-1.8/bin/rushlast
shrinking /nix/store/6cv5m2ssbfsz9kpnw0l8hp978p9rlrw1-rush-1.8/bin/rushwho
shrinking /nix/store/6cv5m2ssbfsz9kpnw0l8hp978p9rlrw1-rush-1.8/sbin/rush
gzipping man pages under /nix/store/6cv5m2ssbfsz9kpnw0l8hp978p9rlrw1-rush-1.8/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/6cv5m2ssbfsz9kpnw0l8hp978p9rlrw1-rush-1.8/bin  /nix/store/6cv5m2ssbfsz9kpnw0l8hp978p9rlrw1-rush-1.8/sbin
patching script interpreter paths in /nix/store/6cv5m2ssbfsz9kpnw0l8hp978p9rlrw1-rush-1.8
checking for references to /build in /nix/store/6cv5m2ssbfsz9kpnw0l8hp978p9rlrw1-rush-1.8...
moving /nix/store/6cv5m2ssbfsz9kpnw0l8hp978p9rlrw1-rush-1.8/sbin/* to /nix/store/6cv5m2ssbfsz9kpnw0l8hp978p9rlrw1-rush-1.8/bin
```

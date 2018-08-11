From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crawl: 0.21.1 -> 0.22.0
Date: Sat, 11 Aug 2018 15:51:52 +0000
Message-ID: <44882.c412283648@nixpkgs.nixlore.dev>
In-Reply-To: <44882@nixpkgs.nixlore.dev>
References: <44882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44882#issuecomment-412283648
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44882&attempt_id=572eabfd-11bd-41ca-b304-e09951a793ad)

Attempted: crawl

The following builds were skipped because they don't evaluate on x86_64-linux: crawl-tiles

Partial log (click to expand)
```
chown 2>/dev/null  /nix/store/d7j3h5kfj5p7nzd0bfs4ddrszf2cl9w2-crawl-0.22.0/bin/crawl || true
chmod 2>/dev/null  /nix/store/d7j3h5kfj5p7nzd0bfs4ddrszf2cl9w2-crawl-0.22.0/bin/crawl || true
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/d7j3h5kfj5p7nzd0bfs4ddrszf2cl9w2-crawl-0.22.0
shrinking /nix/store/d7j3h5kfj5p7nzd0bfs4ddrszf2cl9w2-crawl-0.22.0/bin/crawl
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/d7j3h5kfj5p7nzd0bfs4ddrszf2cl9w2-crawl-0.22.0/bin
patching script interpreter paths in /nix/store/d7j3h5kfj5p7nzd0bfs4ddrszf2cl9w2-crawl-0.22.0
checking for references to /build in /nix/store/d7j3h5kfj5p7nzd0bfs4ddrszf2cl9w2-crawl-0.22.0...
/nix/store/d7j3h5kfj5p7nzd0bfs4ddrszf2cl9w2-crawl-0.22.0
```

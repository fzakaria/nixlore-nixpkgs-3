From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libatomic_ops: 7.6.2 -> 7.6.4
Date: Thu, 29 Mar 2018 22:39:46 +0000
Message-ID: <38083.c377394094@nixpkgs.nixlore.dev>
In-Reply-To: <38083@nixpkgs.nixlore.dev>
References: <38083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38083#issuecomment-377394094
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38083&attempt_id=ebae1cd2-b4a9-48e0-aa42-52dabf0da01b)

Attempted: libatomic_ops

Partial log (click to expand)
```
Patching '/nix/store/0xk4c0kadqwfgah2ff74b7q167qphl8l-libatomic_ops-7.6.4-dev/lib/pkgconfig/atomic_ops.pc' includedir to output /nix/store/0xk4c0kadqwfgah2ff74b7q167qphl8l-libatomic_ops-7.6.4-dev
strip is /nix/store/0fzpxnsanc02i4jsb1yhchjp4p62b2n3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/4sdc1zk5nla415hr0hs763qvyn6jgldf-libatomic_ops-7.6.4/lib
patching script interpreter paths in /nix/store/4sdc1zk5nla415hr0hs763qvyn6jgldf-libatomic_ops-7.6.4
strip is /nix/store/0fzpxnsanc02i4jsb1yhchjp4p62b2n3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/0xk4c0kadqwfgah2ff74b7q167qphl8l-libatomic_ops-7.6.4-dev/lib
patching script interpreter paths in /nix/store/0xk4c0kadqwfgah2ff74b7q167qphl8l-libatomic_ops-7.6.4-dev
strip is /nix/store/0fzpxnsanc02i4jsb1yhchjp4p62b2n3-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/vcfikdjrl0pyklabdxz26rzqwisdz8rm-libatomic_ops-7.6.4-doc
/nix/store/4sdc1zk5nla415hr0hs763qvyn6jgldf-libatomic_ops-7.6.4
```

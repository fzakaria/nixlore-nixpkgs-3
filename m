From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crystal: fix "play" subcommand
Date: Mon, 29 Oct 2018 23:35:55 +0000
Message-ID: <49422.c434119376@nixpkgs.nixlore.dev>
In-Reply-To: <49422@nixpkgs.nixlore.dev>
References: <49422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49422#issuecomment-434119376
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49422&attempt_id=f6c3dd55-ad02-4784-8621-6abc0b4c60b7)

Attempted: crystal, mint, shards

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/9bv5pha5qazmgi60k268rharaihvknnp-shards-0.8.1
shrinking /nix/store/9bv5pha5qazmgi60k268rharaihvknnp-shards-0.8.1/bin/shards
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9bv5pha5qazmgi60k268rharaihvknnp-shards-0.8.1/bin
patching script interpreter paths in /nix/store/9bv5pha5qazmgi60k268rharaihvknnp-shards-0.8.1
checking for references to /build in /nix/store/9bv5pha5qazmgi60k268rharaihvknnp-shards-0.8.1...
/nix/store/qpah85bjiv857dybpl5kq3xgr2w932jr-crystal-0.26.0
/nix/store/4sl4s07anjnv7j7f51z9y4f7da0fbirf-mint-0.2.1
/nix/store/9bv5pha5qazmgi60k268rharaihvknnp-shards-0.8.1
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] govendor: init at 1.0.9
Date: Mon, 10 Sep 2018 14:41:55 +0000
Message-ID: <46485.c419938063@nixpkgs.nixlore.dev>
In-Reply-To: <46485@nixpkgs.nixlore.dev>
References: <46485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46485#issuecomment-419938063
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46485&attempt_id=7984d572-bd39-4be4-9f97-ead86da3e3d3)

Attempted: govendor

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/83j0sy5p2akmj7hs70db5yqpwsvhmcrz-govendor-1.0.9-bin
shrinking /nix/store/83j0sy5p2akmj7hs70db5yqpwsvhmcrz-govendor-1.0.9-bin/bin/govendor
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/83j0sy5p2akmj7hs70db5yqpwsvhmcrz-govendor-1.0.9-bin/bin
patching script interpreter paths in /nix/store/83j0sy5p2akmj7hs70db5yqpwsvhmcrz-govendor-1.0.9-bin
checking for references to /build in /nix/store/83j0sy5p2akmj7hs70db5yqpwsvhmcrz-govendor-1.0.9-bin...
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
/nix/store/83j0sy5p2akmj7hs70db5yqpwsvhmcrz-govendor-1.0.9-bin
```

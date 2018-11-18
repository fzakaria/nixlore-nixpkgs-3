From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lynx: 2.8.9dev.17 -> 2.8.9rel.1
Date: Sun, 18 Nov 2018 22:49:23 +0000
Message-ID: <50636.c439733171@nixpkgs.nixlore.dev>
In-Reply-To: <50636@nixpkgs.nixlore.dev>
References: <50636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50636#issuecomment-439733171
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50636&attempt_id=8a38121c-7f82-43e4-b44b-a6f1bd522db9)

Attempted: lynx

Partial log (click to expand)
```

Use make install-help to install the help-files
Use make install-doc to install extra documentation files

post-installation fixup
gzipping man pages under /nix/store/v9bppm5hwc12n6g1jybgg345j2ydd9vm-lynx-2.8.9rel.1/share/man/
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/v9bppm5hwc12n6g1jybgg345j2ydd9vm-lynx-2.8.9rel.1/bin
patching script interpreter paths in /nix/store/v9bppm5hwc12n6g1jybgg345j2ydd9vm-lynx-2.8.9rel.1
/nix/store/v9bppm5hwc12n6g1jybgg345j2ydd9vm-lynx-2.8.9rel.1
```

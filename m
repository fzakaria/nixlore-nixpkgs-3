From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libredirect: misc changes
Date: Tue, 13 Nov 2018 23:20:02 +0000
Message-ID: <50302.c438476043@nixpkgs.nixlore.dev>
In-Reply-To: <50302@nixpkgs.nixlore.dev>
References: <50302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50302#issuecomment-438476043
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50302&attempt_id=58859357-5f7c-4f3b-9b5d-d36c0a3f2212)

Attempted: libredirect

Partial log (click to expand)
```
install: creating directory '/nix/store/6vn8w14x6a4la0y40iljrkms4vnwb4hc-libredirect-0/lib'
'libredirect.dylib' -> '/nix/store/6vn8w14x6a4la0y40iljrkms4vnwb4hc-libredirect-0/lib/libredirect.dylib'
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/6vn8w14x6a4la0y40iljrkms4vnwb4hc-libredirect-0/lib
patching script interpreter paths in /nix/store/6vn8w14x6a4la0y40iljrkms4vnwb4hc-libredirect-0
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/wci08yhxiw2kgxw4wypdb6mkabcx6yf4-libredirect-0-hook
running install tests
/nix/store/6vn8w14x6a4la0y40iljrkms4vnwb4hc-libredirect-0
```

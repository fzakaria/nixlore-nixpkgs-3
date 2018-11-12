From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libredirect: Add preload wrapper for stat()
Date: Mon, 12 Nov 2018 12:29:04 +0000
Message-ID: <50267.c437861470@nixpkgs.nixlore.dev>
In-Reply-To: <50267@nixpkgs.nixlore.dev>
References: <50267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50267#issuecomment-437861470
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50267&attempt_id=381853c5-aa54-49d7-a58c-a8d4efef6f22)

Attempted: libredirect

Partial log (click to expand)
```
installing
install: creating directory '/nix/store/828lrnr37riwy9i2pfgnp44b2kl43d2q-libredirect-0'
install: creating directory '/nix/store/828lrnr37riwy9i2pfgnp44b2kl43d2q-libredirect-0/lib'
'libredirect.dylib' -> '/nix/store/828lrnr37riwy9i2pfgnp44b2kl43d2q-libredirect-0/lib/libredirect.dylib'
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/828lrnr37riwy9i2pfgnp44b2kl43d2q-libredirect-0/lib
patching script interpreter paths in /nix/store/828lrnr37riwy9i2pfgnp44b2kl43d2q-libredirect-0
running install tests
/nix/store/828lrnr37riwy9i2pfgnp44b2kl43d2q-libredirect-0
```

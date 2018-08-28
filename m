From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] particl-core: 0.16.1 -> 0.16.2
Date: Tue, 28 Aug 2018 21:34:12 +0000
Message-ID: <45718.c416748462@nixpkgs.nixlore.dev>
In-Reply-To: <45718@nixpkgs.nixlore.dev>
References: <45718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45718#issuecomment-416748462
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45718&attempt_id=aa0a621d-8acb-4000-af8d-dcdfc81198e9)

Attempted: particl-core

Partial log (click to expand)
```
 /nix/store/zkfqg7icazgz0kj7rff6zdfbcf3v79sa-coreutils-8.29/bin/mkdir -p '/nix/store/wq33jvijlh3j94ipx747hwywld0cabw1-particl-core-0.16.2.0/lib/pkgconfig'
 /nix/store/zkfqg7icazgz0kj7rff6zdfbcf3v79sa-coreutils-8.29/bin/install -c -m 644 libparticlconsensus.pc '/nix/store/wq33jvijlh3j94ipx747hwywld0cabw1-particl-core-0.16.2.0/lib/pkgconfig'
make[2]: Leaving directory '/private/tmp/nix-build-particl-core-0.16.2.0.drv-0/particl-core-0.16.2.0'
make[1]: Leaving directory '/private/tmp/nix-build-particl-core-0.16.2.0.drv-0/particl-core-0.16.2.0'
post-installation fixup
gzipping man pages under /nix/store/wq33jvijlh3j94ipx747hwywld0cabw1-particl-core-0.16.2.0/share/man/
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/wq33jvijlh3j94ipx747hwywld0cabw1-particl-core-0.16.2.0/lib  /nix/store/wq33jvijlh3j94ipx747hwywld0cabw1-particl-core-0.16.2.0/bin
patching script interpreter paths in /nix/store/wq33jvijlh3j94ipx747hwywld0cabw1-particl-core-0.16.2.0
/nix/store/wq33jvijlh3j94ipx747hwywld0cabw1-particl-core-0.16.2.0
```

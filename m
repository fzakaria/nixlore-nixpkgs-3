From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Firefox on Darwin
Date: Wed, 01 Aug 2018 02:02:43 +0000
Message-ID: <44186.c409424417@nixpkgs.nixlore.dev>
In-Reply-To: <44186@nixpkgs.nixlore.dev>
References: <44186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44186#issuecomment-409424417
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44186&attempt_id=83de2c37-98ba-48e2-b127-57af46b09595)

Attempted: libuv, xcbuild

The following builds were skipped because they don't evaluate on x86_64-linux: darwin.objc4

Partial log (click to expand)
```
building '/nix/store/liyknf0wrazv0lasb6vrz338k8rg8d6k-SDKs.drv'...
building '/nix/store/wsw4pm0k1j6lr95p22hclaifnvbya8hm-Toolchains.drv'...
building '/nix/store/d50ydvrcdgk9pk2isndashnyj98d7l79-Platforms.drv'...
building '/nix/store/rra783hxqmmkwr0cvqcgd7zq3hfzki5z-xcrun.drv'...
building '/nix/store/0qdwa98w2v0sb8z9v0blfw7f77i8ilmv-xcodebuild-0.1.2-pre.drv'...
shrinking RPATHs of ELF executables and libraries in /nix/store/vzi8rhh1n8r2lyl1m7wkryzl0m0c420w-xcodebuild-0.1.2-pre
patching script interpreter paths in /nix/store/vzi8rhh1n8r2lyl1m7wkryzl0m0c420w-xcodebuild-0.1.2-pre
checking for references to /build in /nix/store/vzi8rhh1n8r2lyl1m7wkryzl0m0c420w-xcodebuild-0.1.2-pre...
/nix/store/3jzza70h4xlcl65py98y0ddq3sr3nv6z-libuv-1.21.0
/nix/store/vzi8rhh1n8r2lyl1m7wkryzl0m0c420w-xcodebuild-0.1.2-pre
```

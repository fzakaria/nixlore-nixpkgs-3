From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Backport 18.09] nextcloud module: init
Date: Thu, 04 Oct 2018 08:58:22 +0000
Message-ID: <47859.c426939884@nixpkgs.nixlore.dev>
In-Reply-To: <47859@nixpkgs.nixlore.dev>
References: <47859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47859#issuecomment-426939884
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47859&attempt_id=851f6442-c17d-4a4c-b1f8-f19d0685de71)

Attempted: nextcloud

Partial log (click to expand)
```
building
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ar3fnalsd3dy3cn4ikjf7z52q7mrrlyx-nextcloud-14.0.1
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ar3fnalsd3dy3cn4ikjf7z52q7mrrlyx-nextcloud-14.0.1/lib
patching script interpreter paths in /nix/store/ar3fnalsd3dy3cn4ikjf7z52q7mrrlyx-nextcloud-14.0.1
checking for references to /build in /nix/store/ar3fnalsd3dy3cn4ikjf7z52q7mrrlyx-nextcloud-14.0.1...
/nix/store/ar3fnalsd3dy3cn4ikjf7z52q7mrrlyx-nextcloud-14.0.1
```

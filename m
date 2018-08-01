From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix build packages edk2 and bazaar
Date: Wed, 01 Aug 2018 09:48:50 +0000
Message-ID: <44298.c409518692@nixpkgs.nixlore.dev>
In-Reply-To: <44298@nixpkgs.nixlore.dev>
References: <44298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44298#issuecomment-409518692
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44298&attempt_id=991fe922-ff4a-40c7-9579-c8be895f686f)

Attempted: bazaar

The following builds were skipped because they don't evaluate on x86_64-darwin: edk2

Partial log (click to expand)
```
Installing collected packages: bzr
Successfully installed bzr-2.7.0
/private/tmp/nix-build-bazaar-2.7.0.drv-0/bzr-2.7.0
post-installation fixup
moving /nix/store/h4g47d0j3c4f5mhc4kbki738c1g3s74x-bazaar-2.7.0/man to /nix/store/h4g47d0j3c4f5mhc4kbki738c1g3s74x-bazaar-2.7.0/share/man
gzipping man pages under /nix/store/h4g47d0j3c4f5mhc4kbki738c1g3s74x-bazaar-2.7.0/share/man/
strip is /nix/store/qfxcr8c4fg7lkybrny9n2sb77bmippdx-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/h4g47d0j3c4f5mhc4kbki738c1g3s74x-bazaar-2.7.0/lib  /nix/store/h4g47d0j3c4f5mhc4kbki738c1g3s74x-bazaar-2.7.0/bin
patching script interpreter paths in /nix/store/h4g47d0j3c4f5mhc4kbki738c1g3s74x-bazaar-2.7.0
wrapping `/nix/store/h4g47d0j3c4f5mhc4kbki738c1g3s74x-bazaar-2.7.0/bin/bzr'...
```

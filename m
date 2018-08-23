From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Bumping mono to 5.4.1.6 for Emby package
Date: Thu, 23 Aug 2018 22:34:09 +0000
Message-ID: <45516.c415592411@nixpkgs.nixlore.dev>
In-Reply-To: <45516@nixpkgs.nixlore.dev>
References: <45516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45516#issuecomment-415592411
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45516&attempt_id=82ce2482-eee7-4699-a66b-c292042d996f)

Attempted: emby

Partial log (click to expand)
```
no configure script, doing nothing
building
glibPreInstallPhase
installing
glibPreFixupPhase
post-installation fixup
/nix/store/5im29qx9rni3w8l3j8i2yr22sin55kxv-cctools-binutils-darwin/bin/strip is /nix/store/5im29qx9rni3w8l3j8i2yr22sin55kxv-cctools-binutils-darwin/bin/strip
stripping (with command /nix/store/5im29qx9rni3w8l3j8i2yr22sin55kxv-cctools-binutils-darwin/bin/strip and flags -S) in /nix/store/0v9my0djlzwghap3jdq8c9kszvxdy51b-emby-3.4.1.0/bin
patching script interpreter paths in /nix/store/0v9my0djlzwghap3jdq8c9kszvxdy51b-emby-3.4.1.0
/nix/store/0v9my0djlzwghap3jdq8c9kszvxdy51b-emby-3.4.1.0
```

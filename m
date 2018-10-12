From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qemu: enable smartcard support
Date: Fri, 12 Oct 2018 19:17:38 +0000
Message-ID: <48282.c429433000@nixpkgs.nixlore.dev>
In-Reply-To: <48282@nixpkgs.nixlore.dev>
References: <48282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48282#issuecomment-429433000
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48282&attempt_id=80407cb8-4b8e-4456-9630-e1c1c13e5c39)

Attempted: libcacard, qemu

The following builds were skipped because they don't evaluate on x86_64-darwin: spice

Partial log (click to expand)
```
make[3]: Leaving directory '/private/tmp/nix-build-libcacard-2.6.1.drv-0/libcacard-2.6.1'
make[2]: Leaving directory '/private/tmp/nix-build-libcacard-2.6.1.drv-0/libcacard-2.6.1'
make[1]: Leaving directory '/private/tmp/nix-build-libcacard-2.6.1.drv-0/libcacard-2.6.1'
glibPreFixupPhase
post-installation fixup
strip is /nix/store/9xjkb4xz0b5lmizij9ppxy7lkxdxhx6b-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/l5ik7fba3ham9zvmy97llxyjjr57fg7m-libcacard-2.6.1/lib
patching script interpreter paths in /nix/store/l5ik7fba3ham9zvmy97llxyjjr57fg7m-libcacard-2.6.1
/nix/store/l5ik7fba3ham9zvmy97llxyjjr57fg7m-libcacard-2.6.1
/nix/store/q576vmx9am9nvcynxcfvpfbzif5bnggn-qemu-3.0.0
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thonny: 3.0.1 -> 3.0.5
Date: Sun, 28 Oct 2018 20:21:35 +0000
Message-ID: <49303.c433738016@nixpkgs.nixlore.dev>
In-Reply-To: <49303@nixpkgs.nixlore.dev>
References: <49303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49303#issuecomment-433738016
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49303&attempt_id=19bb6504-403b-4e82-be3e-30b0fa8d34bd)

Attempted: thonny

Partial log (click to expand)
```
Successfully installed thonny-3.0.5
/build/source
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/0jxrvkhw0qg0sh6chkyavif0xwf9q48x-thonny-3.0.5
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0jxrvkhw0qg0sh6chkyavif0xwf9q48x-thonny-3.0.5/lib  /nix/store/0jxrvkhw0qg0sh6chkyavif0xwf9q48x-thonny-3.0.5/bin
patching script interpreter paths in /nix/store/0jxrvkhw0qg0sh6chkyavif0xwf9q48x-thonny-3.0.5
checking for references to /build in /nix/store/0jxrvkhw0qg0sh6chkyavif0xwf9q48x-thonny-3.0.5...
wrapping `/nix/store/0jxrvkhw0qg0sh6chkyavif0xwf9q48x-thonny-3.0.5/bin/.thonny-wrapped'...
/nix/store/0jxrvkhw0qg0sh6chkyavif0xwf9q48x-thonny-3.0.5
```

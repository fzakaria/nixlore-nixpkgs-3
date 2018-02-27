From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librelp: 1.2.12 -> 1.2.14
Date: Tue, 27 Feb 2018 06:05:12 +0000
Message-ID: <35802.c368757992@nixpkgs.nixlore.dev>
In-Reply-To: <35802@nixpkgs.nixlore.dev>
References: <35802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35802#issuecomment-368757992
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35802&attempt_id=57d1d4a9-87d6-4365-90b0-ed7f0fb28453)

Partial log (click to expand)
```
make[2]: Leaving directory '/tmp/nix-build-librelp-1.2.14.drv-0/librelp-1.2.14'
make[1]: Leaving directory '/tmp/nix-build-librelp-1.2.14.drv-0/librelp-1.2.14'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/8h9pj41013zl5mvi0k69zvl7wrc13bz5-librelp-1.2.14
shrinking /nix/store/8h9pj41013zl5mvi0k69zvl7wrc13bz5-librelp-1.2.14/lib/librelp.so.0.3.0
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/8h9pj41013zl5mvi0k69zvl7wrc13bz5-librelp-1.2.14/lib 
patching script interpreter paths in /nix/store/8h9pj41013zl5mvi0k69zvl7wrc13bz5-librelp-1.2.14
checking for references to /tmp/nix-build-librelp-1.2.14.drv-0 in /nix/store/8h9pj41013zl5mvi0k69zvl7wrc13bz5-librelp-1.2.14...
/nix/store/8h9pj41013zl5mvi0k69zvl7wrc13bz5-librelp-1.2.14
```

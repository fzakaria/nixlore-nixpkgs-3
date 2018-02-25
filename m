From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dhall: passthru dhall prelude
Date: Sun, 25 Feb 2018 18:26:45 +0000
Message-ID: <35558.c368331997@nixpkgs.nixlore.dev>
In-Reply-To: <35558@nixpkgs.nixlore.dev>
References: <35558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35558#issuecomment-368331997
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35558&attempt_id=2c18540a-1d7b-456a-aacd-0e815c6a6016)

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/3c6g5xwas2kv5mns670nhpy55prbdnac-dhall-1.8.2
shrinking /nix/store/3c6g5xwas2kv5mns670nhpy55prbdnac-dhall-1.8.2/bin/dhall-format
shrinking /nix/store/3c6g5xwas2kv5mns670nhpy55prbdnac-dhall-1.8.2/bin/dhall
shrinking /nix/store/3c6g5xwas2kv5mns670nhpy55prbdnac-dhall-1.8.2/bin/dhall-hash
shrinking /nix/store/3c6g5xwas2kv5mns670nhpy55prbdnac-dhall-1.8.2/lib/ghc-8.2.2/x86_64-linux-ghc-8.2.2/libHSdhall-1.8.2-1wGHSNzkT58LCxxNxzgqy3-ghc8.2.2.so
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/3c6g5xwas2kv5mns670nhpy55prbdnac-dhall-1.8.2/lib  /nix/store/3c6g5xwas2kv5mns670nhpy55prbdnac-dhall-1.8.2/bin 
patching script interpreter paths in /nix/store/3c6g5xwas2kv5mns670nhpy55prbdnac-dhall-1.8.2
checking for references to /tmp/nix-build-dhall-1.8.2.drv-0 in /nix/store/3c6g5xwas2kv5mns670nhpy55prbdnac-dhall-1.8.2...
/nix/store/3c6g5xwas2kv5mns670nhpy55prbdnac-dhall-1.8.2
```

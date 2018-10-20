From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flatbuffers: 1.8.0 -> 1.10.0
Date: Sat, 20 Oct 2018 13:30:14 +0000
Message-ID: <48521.c431582283@nixpkgs.nixlore.dev>
In-Reply-To: <48521@nixpkgs.nixlore.dev>
References: <48521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48521#issuecomment-431582283
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48521&attempt_id=a53624c1-4246-4b46-8c20-61a7414ac430)

Attempted: flatbuffers

Partial log (click to expand)
```
-- Installing: /nix/store/0wfkd6fpqv140bqd8wk9nfcf6pd7g74l-flatbuffers-1.10.0/lib/cmake/flatbuffers/FlatcTargets.cmake
-- Installing: /nix/store/0wfkd6fpqv140bqd8wk9nfcf6pd7g74l-flatbuffers-1.10.0/lib/cmake/flatbuffers/FlatcTargets-release.cmake
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/0wfkd6fpqv140bqd8wk9nfcf6pd7g74l-flatbuffers-1.10.0
shrinking /nix/store/0wfkd6fpqv140bqd8wk9nfcf6pd7g74l-flatbuffers-1.10.0/bin/flatc
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0wfkd6fpqv140bqd8wk9nfcf6pd7g74l-flatbuffers-1.10.0/lib  /nix/store/0wfkd6fpqv140bqd8wk9nfcf6pd7g74l-flatbuffers-1.10.0/bin
patching script interpreter paths in /nix/store/0wfkd6fpqv140bqd8wk9nfcf6pd7g74l-flatbuffers-1.10.0
checking for references to /build in /nix/store/0wfkd6fpqv140bqd8wk9nfcf6pd7g74l-flatbuffers-1.10.0...
/nix/store/0wfkd6fpqv140bqd8wk9nfcf6pd7g74l-flatbuffers-1.10.0
```

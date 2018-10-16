From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flatbuffers: 1.8.0 -> 1.10.0
Date: Tue, 16 Oct 2018 06:08:22 +0000
Message-ID: <48521.c430112713@nixpkgs.nixlore.dev>
In-Reply-To: <48521@nixpkgs.nixlore.dev>
References: <48521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48521#issuecomment-430112713
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48521&attempt_id=22ba1395-9464-4781-902e-2417f08485f3)

Attempted: flatbuffers

Partial log (click to expand)
```
-- Installing: /nix/store/d9cmwgqm379cyayfjph5kybdk9r91qww-flatbuffers-1.10.0/lib/cmake/flatbuffers/FlatcTargets.cmake
-- Installing: /nix/store/d9cmwgqm379cyayfjph5kybdk9r91qww-flatbuffers-1.10.0/lib/cmake/flatbuffers/FlatcTargets-release.cmake
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/d9cmwgqm379cyayfjph5kybdk9r91qww-flatbuffers-1.10.0
shrinking /nix/store/d9cmwgqm379cyayfjph5kybdk9r91qww-flatbuffers-1.10.0/bin/flatc
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/d9cmwgqm379cyayfjph5kybdk9r91qww-flatbuffers-1.10.0/lib  /nix/store/d9cmwgqm379cyayfjph5kybdk9r91qww-flatbuffers-1.10.0/bin
patching script interpreter paths in /nix/store/d9cmwgqm379cyayfjph5kybdk9r91qww-flatbuffers-1.10.0
checking for references to /build in /nix/store/d9cmwgqm379cyayfjph5kybdk9r91qww-flatbuffers-1.10.0...
/nix/store/d9cmwgqm379cyayfjph5kybdk9r91qww-flatbuffers-1.10.0
```

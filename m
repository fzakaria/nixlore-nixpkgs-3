From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libhttpseverywhere: fix build (tests)
Date: Wed, 21 Mar 2018 11:00:42 +0000
Message-ID: <37546.c374900481@nixpkgs.nixlore.dev>
In-Reply-To: <37546@nixpkgs.nixlore.dev>
References: <37546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37546#issuecomment-374900481
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37546&attempt_id=47e5ba5b-22ac-4faa-862d-f33999bd91df)

Attempted: libhttpseverywhere

Partial log (click to expand)
```
shrinking /nix/store/r297axwdr0dz8b2rdbx465vsxv13nz1h-libhttpseverywhere-0.8.0/lib/libhttpseverywhere-0.8.so.0.8.0
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/r297axwdr0dz8b2rdbx465vsxv13nz1h-libhttpseverywhere-0.8.0/lib
patching script interpreter paths in /nix/store/r297axwdr0dz8b2rdbx465vsxv13nz1h-libhttpseverywhere-0.8.0
checking for references to /build in /nix/store/r297axwdr0dz8b2rdbx465vsxv13nz1h-libhttpseverywhere-0.8.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/7rq5naanr138qwmnf2gc3cpdcql8q9bz-libhttpseverywhere-0.8.0-devdoc
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/7rq5naanr138qwmnf2gc3cpdcql8q9bz-libhttpseverywhere-0.8.0-devdoc
checking for references to /build in /nix/store/7rq5naanr138qwmnf2gc3cpdcql8q9bz-libhttpseverywhere-0.8.0-devdoc...
/nix/store/r297axwdr0dz8b2rdbx465vsxv13nz1h-libhttpseverywhere-0.8.0
```

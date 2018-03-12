From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgroove: fix build
Date: Mon, 12 Mar 2018 19:17:47 +0000
Message-ID: <36626.c372431144@nixpkgs.nixlore.dev>
In-Reply-To: <36626@nixpkgs.nixlore.dev>
References: <36626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36626#issuecomment-372431144
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36626&attempt_id=80bcf78a-d736-4630-8717-00d2562c63f2)

Attempted: libgroove

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/nl00rvywvmg5b4i9a6w4q8nqs3r7v4jw-libgroove-4.3.0
shrinking /nix/store/nl00rvywvmg5b4i9a6w4q8nqs3r7v4jw-libgroove-4.3.0/lib/libgrooveloudness.so.4.3.0
shrinking /nix/store/nl00rvywvmg5b4i9a6w4q8nqs3r7v4jw-libgroove-4.3.0/lib/libgrooveplayer.so.4.3.0
shrinking /nix/store/nl00rvywvmg5b4i9a6w4q8nqs3r7v4jw-libgroove-4.3.0/lib/libgroovefingerprinter.so.4.3.0
shrinking /nix/store/nl00rvywvmg5b4i9a6w4q8nqs3r7v4jw-libgroove-4.3.0/lib/libgroove.so.4.3.0
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/nl00rvywvmg5b4i9a6w4q8nqs3r7v4jw-libgroove-4.3.0/lib 
patching script interpreter paths in /nix/store/nl00rvywvmg5b4i9a6w4q8nqs3r7v4jw-libgroove-4.3.0
checking for references to /tmp/nix-build-libgroove-4.3.0.drv-0 in /nix/store/nl00rvywvmg5b4i9a6w4q8nqs3r7v4jw-libgroove-4.3.0...
/nix/store/nl00rvywvmg5b4i9a6w4q8nqs3r7v4jw-libgroove-4.3.0
```

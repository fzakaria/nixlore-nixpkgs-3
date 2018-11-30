From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update macOS frameworks to 10.12
Date: Fri, 30 Nov 2018 02:32:31 +0000
Message-ID: <47678.c443069205@nixpkgs.nixlore.dev>
In-Reply-To: <47678@nixpkgs.nixlore.dev>
References: <47678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47678#issuecomment-443069205
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47678&attempt_id=54b5a4de-b3fe-4793-a393-3f0f3fb47b15)

Attempted: xcbuild

Partial log (click to expand)
```
shrinking /nix/store/cm517nbmzvlx5rbh6iq43inacdjrcl49-xcbuild-0.1.2-pre/bin/builtin-copy
shrinking /nix/store/cm517nbmzvlx5rbh6iq43inacdjrcl49-xcbuild-0.1.2-pre/bin/actool
strip is /nix/store/0z21vv6i3bg0p5k7pf0cg5qzv2psnpr7-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/cm517nbmzvlx5rbh6iq43inacdjrcl49-xcbuild-0.1.2-pre/lib  /nix/store/cm517nbmzvlx5rbh6iq43inacdjrcl49-xcbuild-0.1.2-pre/bin
patching script interpreter paths in /nix/store/cm517nbmzvlx5rbh6iq43inacdjrcl49-xcbuild-0.1.2-pre
checking for references to /build/ in /nix/store/cm517nbmzvlx5rbh6iq43inacdjrcl49-xcbuild-0.1.2-pre...
building '/nix/store/qphwdw6q4i3i6mfg0yw4dad5f9dxyb56-xcodebuild-0.1.2-pre.drv'...
shrinking RPATHs of ELF executables and libraries in /nix/store/q92drb11mkrzb5w5y53z29cy01syxf9i-xcodebuild-0.1.2-pre
patching script interpreter paths in /nix/store/q92drb11mkrzb5w5y53z29cy01syxf9i-xcodebuild-0.1.2-pre
checking for references to /build/ in /nix/store/q92drb11mkrzb5w5y53z29cy01syxf9i-xcodebuild-0.1.2-pre...
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] epoxy: explicitly search libGL path as fallback
Date: Sat, 31 Mar 2018 05:15:54 +0000
Message-ID: <38168.c377667046@nixpkgs.nixlore.dev>
In-Reply-To: <38168@nixpkgs.nixlore.dev>
References: <38168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38168#issuecomment-377667046
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38168&attempt_id=41a44145-f6e3-4fa4-bbdd-d07c8668762f)

Attempted: epoxy

Partial log (click to expand)
```
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7j66vmgdxhiqb24cwapk1padg8870zy6-epoxy-1.5.0/lib
patching script interpreter paths in /nix/store/7j66vmgdxhiqb24cwapk1padg8870zy6-epoxy-1.5.0
checking for references to /build in /nix/store/7j66vmgdxhiqb24cwapk1padg8870zy6-epoxy-1.5.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/4vb0p8khwzfamwqzamfbgkh46h6gcsyh-epoxy-1.5.0-dev
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4vb0p8khwzfamwqzamfbgkh46h6gcsyh-epoxy-1.5.0-dev/lib
patching script interpreter paths in /nix/store/4vb0p8khwzfamwqzamfbgkh46h6gcsyh-epoxy-1.5.0-dev
checking for references to /build in /nix/store/4vb0p8khwzfamwqzamfbgkh46h6gcsyh-epoxy-1.5.0-dev...
/nix/store/7j66vmgdxhiqb24cwapk1padg8870zy6-epoxy-1.5.0
```

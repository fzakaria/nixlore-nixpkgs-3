From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] urlscan: 0.8.6 -> 0.8.7
Date: Sun, 11 Mar 2018 13:36:19 +0000
Message-ID: <36792.c372116109@nixpkgs.nixlore.dev>
In-Reply-To: <36792@nixpkgs.nixlore.dev>
References: <36792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36792#issuecomment-372116109
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36792&attempt_id=05b9f66b-11ea-4dd4-a25a-e1a43736f78e)

Attempted: urlscan

Partial log (click to expand)
```
/build/source
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/vz8yidgr8sk03n0rzpbi8nyxk6nqn63j-urlscan-0.8.7
gzipping man pages under /nix/store/vz8yidgr8sk03n0rzpbi8nyxk6nqn63j-urlscan-0.8.7/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/vz8yidgr8sk03n0rzpbi8nyxk6nqn63j-urlscan-0.8.7/lib  /nix/store/vz8yidgr8sk03n0rzpbi8nyxk6nqn63j-urlscan-0.8.7/bin
patching script interpreter paths in /nix/store/vz8yidgr8sk03n0rzpbi8nyxk6nqn63j-urlscan-0.8.7
checking for references to /build in /nix/store/vz8yidgr8sk03n0rzpbi8nyxk6nqn63j-urlscan-0.8.7...
wrapping `/nix/store/vz8yidgr8sk03n0rzpbi8nyxk6nqn63j-urlscan-0.8.7/bin/urlscan'...
/nix/store/vz8yidgr8sk03n0rzpbi8nyxk6nqn63j-urlscan-0.8.7
```

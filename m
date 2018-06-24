From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] x2goclient: fix build with qt 5.11
Date: Sun, 24 Jun 2018 18:22:45 +0000
Message-ID: <42382.c399776644@nixpkgs.nixlore.dev>
In-Reply-To: <42382@nixpkgs.nixlore.dev>
References: <42382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42382#issuecomment-399776644
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42382&attempt_id=cf612eb6-1175-47b9-8efa-6bed242705a9)

Attempted: x2goclient

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/jc1a11c9a8sa57aj15hyn33gwk1izg6d-x2goclient-4.1.2.0
shrinking /nix/store/jc1a11c9a8sa57aj15hyn33gwk1izg6d-x2goclient-4.1.2.0/bin/.x2goclient-wrapped
gzipping man pages under /nix/store/jc1a11c9a8sa57aj15hyn33gwk1izg6d-x2goclient-4.1.2.0/share/man/
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jc1a11c9a8sa57aj15hyn33gwk1izg6d-x2goclient-4.1.2.0/bin
patching script interpreter paths in /nix/store/jc1a11c9a8sa57aj15hyn33gwk1izg6d-x2goclient-4.1.2.0
checking for references to /build in /nix/store/jc1a11c9a8sa57aj15hyn33gwk1izg6d-x2goclient-4.1.2.0...
postPatchMkspecs
/nix/store/jc1a11c9a8sa57aj15hyn33gwk1izg6d-x2goclient-4.1.2.0
```

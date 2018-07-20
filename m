From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] file: patch for CVE-2018-10360
Date: Fri, 20 Jul 2018 17:03:08 +0000
Message-ID: <43856.c406663488@nixpkgs.nixlore.dev>
In-Reply-To: <43856@nixpkgs.nixlore.dev>
References: <43856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43856#issuecomment-406663488
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43856&attempt_id=85cadf11-2bb7-4f32-a14f-0e5d484fd668)

Attempted: file

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/3by4118h9jsxbyfkwzbaxk9g6hc771iw-file-5.33
shrinking /nix/store/3by4118h9jsxbyfkwzbaxk9g6hc771iw-file-5.33/bin/file
shrinking /nix/store/3by4118h9jsxbyfkwzbaxk9g6hc771iw-file-5.33/lib/libmagic.so.1.0.0
gzipping man pages under /nix/store/3by4118h9jsxbyfkwzbaxk9g6hc771iw-file-5.33/share/man/
strip is /nix/store/7iyn7gn33i7xxjgmwf25k20246y6nd9d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3by4118h9jsxbyfkwzbaxk9g6hc771iw-file-5.33/lib  /nix/store/3by4118h9jsxbyfkwzbaxk9g6hc771iw-file-5.33/bin
patching script interpreter paths in /nix/store/3by4118h9jsxbyfkwzbaxk9g6hc771iw-file-5.33
checking for references to /build in /nix/store/3by4118h9jsxbyfkwzbaxk9g6hc771iw-file-5.33...
/nix/store/3by4118h9jsxbyfkwzbaxk9g6hc771iw-file-5.33
```

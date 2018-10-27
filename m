From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireshark: include headers in wireshark.dev, to support building wireshark plugins
Date: Sat, 27 Oct 2018 11:47:04 +0000
Message-ID: <49242.c433613614@nixpkgs.nixlore.dev>
In-Reply-To: <49242@nixpkgs.nixlore.dev>
References: <49242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49242#issuecomment-433613614
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49242&attempt_id=2b759aac-fe81-4f5d-9b0a-d47a70f49f41)

Attempted: wireshark

Partial log (click to expand)
```
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/sr5p0pyrk93xh7w27npqni9w0r9clp7x-wireshark-qt-2.6.4/lib  /nix/store/sr5p0pyrk93xh7w27npqni9w0r9clp7x-wireshark-qt-2.6.4/bin
patching script interpreter paths in /nix/store/sr5p0pyrk93xh7w27npqni9w0r9clp7x-wireshark-qt-2.6.4
checking for references to /build in /nix/store/sr5p0pyrk93xh7w27npqni9w0r9clp7x-wireshark-qt-2.6.4...
shrinking RPATHs of ELF executables and libraries in /nix/store/vv34a68i4zpcmijv4v8y20337kky78nd-wireshark-qt-2.6.4-dev
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vv34a68i4zpcmijv4v8y20337kky78nd-wireshark-qt-2.6.4-dev/lib
patching script interpreter paths in /nix/store/vv34a68i4zpcmijv4v8y20337kky78nd-wireshark-qt-2.6.4-dev
checking for references to /build in /nix/store/vv34a68i4zpcmijv4v8y20337kky78nd-wireshark-qt-2.6.4-dev...
postPatchMkspecs
```

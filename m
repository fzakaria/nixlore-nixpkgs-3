From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] standardnotes: init at 2.3.12
Date: Fri, 09 Nov 2018 21:13:57 +0000
Message-ID: <50069.c437497062@nixpkgs.nixlore.dev>
In-Reply-To: <50069@nixpkgs.nixlore.dev>
References: <50069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50069#issuecomment-437497062
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50069&attempt_id=a02c3e85-6f7f-479a-9a5e-169b83f67f66)

Attempted: standardnotes

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/zgpzawzrqqh4gcfdj1yxaan4hz6m7a0a-standardnotes-2.3.12
shrinking /nix/store/zgpzawzrqqh4gcfdj1yxaan4hz6m7a0a-standardnotes-2.3.12/share/standardNotes.AppImage
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zgpzawzrqqh4gcfdj1yxaan4hz6m7a0a-standardnotes-2.3.12/bin
patching script interpreter paths in /nix/store/zgpzawzrqqh4gcfdj1yxaan4hz6m7a0a-standardnotes-2.3.12
/nix/store/zgpzawzrqqh4gcfdj1yxaan4hz6m7a0a-standardnotes-2.3.12/bin/standardnotes: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/zgpzawzrqqh4gcfdj1yxaan4hz6m7a0a-standardnotes-2.3.12...
/nix/store/zgpzawzrqqh4gcfdj1yxaan4hz6m7a0a-standardnotes-2.3.12
```

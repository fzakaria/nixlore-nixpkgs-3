From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shotcut: 18.09.16 -> 18.10.01
Date: Wed, 03 Oct 2018 10:29:44 +0000
Message-ID: <47729.c426587159@nixpkgs.nixlore.dev>
In-Reply-To: <47729@nixpkgs.nixlore.dev>
References: <47729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47729#issuecomment-426587159
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47729&attempt_id=ca9c29b7-0b58-42ee-b304-72defd326c3e)

Attempted: shotcut

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/s4f8hjka7g1jggp8nkhrzqn48rbh17w7-shotcut-18.10.01
shrinking /nix/store/s4f8hjka7g1jggp8nkhrzqn48rbh17w7-shotcut-18.10.01/bin/.shotcut-wrapped
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/s4f8hjka7g1jggp8nkhrzqn48rbh17w7-shotcut-18.10.01/bin
patching script interpreter paths in /nix/store/s4f8hjka7g1jggp8nkhrzqn48rbh17w7-shotcut-18.10.01
/nix/store/s4f8hjka7g1jggp8nkhrzqn48rbh17w7-shotcut-18.10.01/share/shotcut/qml/export-edl/rebuild.sh: interpreter directive changed from "/bin/sh" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/s4f8hjka7g1jggp8nkhrzqn48rbh17w7-shotcut-18.10.01...
postPatchMkspecs
postPatchMkspecs
/nix/store/s4f8hjka7g1jggp8nkhrzqn48rbh17w7-shotcut-18.10.01
```

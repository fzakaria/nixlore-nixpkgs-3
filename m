From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gpgme: 1.11.1 -> 1.12.0
Date: Sat, 13 Oct 2018 03:01:14 +0000
Message-ID: <48129.c429505897@nixpkgs.nixlore.dev>
In-Reply-To: <48129@nixpkgs.nixlore.dev>
References: <48129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48129#issuecomment-429505897
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48129&attempt_id=c91ff029-2419-4125-b9cb-283a2da637d3)

Attempted: gpgme

Partial log (click to expand)
```
shrinking /nix/store/pjdfzx3v88iyd82psmj0wml2msqadh24-gpgme-1.12.0-dev/bin/gpgme-tool
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/pjdfzx3v88iyd82psmj0wml2msqadh24-gpgme-1.12.0-dev/lib  /nix/store/pjdfzx3v88iyd82psmj0wml2msqadh24-gpgme-1.12.0-dev/bin
patching script interpreter paths in /nix/store/pjdfzx3v88iyd82psmj0wml2msqadh24-gpgme-1.12.0-dev
/nix/store/pjdfzx3v88iyd82psmj0wml2msqadh24-gpgme-1.12.0-dev/bin/gpgme-config: interpreter directive changed from "/bin/sh" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/pjdfzx3v88iyd82psmj0wml2msqadh24-gpgme-1.12.0-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/ap5r0v1i5vk070zl5dhf72nq1ll8h4d7-gpgme-1.12.0-info
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/ap5r0v1i5vk070zl5dhf72nq1ll8h4d7-gpgme-1.12.0-info
checking for references to /build in /nix/store/ap5r0v1i5vk070zl5dhf72nq1ll8h4d7-gpgme-1.12.0-info...
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RDY] apvlv: add .desktop file
Date: Mon, 15 Oct 2018 09:14:43 +0000
Message-ID: <48095.c429768265@nixpkgs.nixlore.dev>
In-Reply-To: <48095@nixpkgs.nixlore.dev>
References: <48095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48095#issuecomment-429768265
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48095&attempt_id=447af935-0eaa-4151-9c5f-eac1d8a9beab)

Attempted: apvlv

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
Wrapping program /nix/store/cx1rfc4iw34slghdlx4vz9sgzbday2ks-apvlv-0.1.5/bin/apvlv
shrinking RPATHs of ELF executables and libraries in /nix/store/cx1rfc4iw34slghdlx4vz9sgzbday2ks-apvlv-0.1.5
shrinking /nix/store/cx1rfc4iw34slghdlx4vz9sgzbday2ks-apvlv-0.1.5/bin/.apvlv-wrapped
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/cx1rfc4iw34slghdlx4vz9sgzbday2ks-apvlv-0.1.5/bin
patching script interpreter paths in /nix/store/cx1rfc4iw34slghdlx4vz9sgzbday2ks-apvlv-0.1.5
checking for references to /build in /nix/store/cx1rfc4iw34slghdlx4vz9sgzbday2ks-apvlv-0.1.5...
/nix/store/cx1rfc4iw34slghdlx4vz9sgzbday2ks-apvlv-0.1.5
```

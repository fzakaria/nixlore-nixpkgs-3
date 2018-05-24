From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nheko: 0.4.0 -> 0.4.1
Date: Thu, 24 May 2018 15:59:04 +0000
Message-ID: <41030.c391767936@nixpkgs.nixlore.dev>
In-Reply-To: <41030@nixpkgs.nixlore.dev>
References: <41030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41030#issuecomment-391767936
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41030&attempt_id=e687005c-d478-40f2-b0bd-ff5801214925)

Attempted: nheko

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/gcm4b5c5k2d8vr02npbccpzh13yhd3fg-nheko-0.4.1
shrinking /nix/store/gcm4b5c5k2d8vr02npbccpzh13yhd3fg-nheko-0.4.1/bin/nheko
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/gcm4b5c5k2d8vr02npbccpzh13yhd3fg-nheko-0.4.1/bin
patching script interpreter paths in /nix/store/gcm4b5c5k2d8vr02npbccpzh13yhd3fg-nheko-0.4.1
checking for references to /build in /nix/store/gcm4b5c5k2d8vr02npbccpzh13yhd3fg-nheko-0.4.1...
postPatchMkspecs
/nix/store/gcm4b5c5k2d8vr02npbccpzh13yhd3fg-nheko-0.4.1
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc-snapshot: revive and update to latest 8 snapshot
Date: Sun, 10 Jun 2018 07:47:57 +0000
Message-ID: <41781.c396028557@nixpkgs.nixlore.dev>
In-Reply-To: <41781@nixpkgs.nixlore.dev>
References: <41781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41781#issuecomment-396028557
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41781&attempt_id=87254b46-3b88-45f9-8d96-7a38f2d54ec3)

Attempted: gcc-snapshot

Partial log (click to expand)
```
patching sources
updateAutotoolsGnuConfigScriptsPhase
configuring
no configure script, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/rfcrfx6hax06bkpzcya24j9ahr1kqcvd-gcc-wrapper-8-20180608
patching script interpreter paths in /nix/store/rfcrfx6hax06bkpzcya24j9ahr1kqcvd-gcc-wrapper-8-20180608
checking for references to /build in /nix/store/rfcrfx6hax06bkpzcya24j9ahr1kqcvd-gcc-wrapper-8-20180608...
/nix/store/rfcrfx6hax06bkpzcya24j9ahr1kqcvd-gcc-wrapper-8-20180608
```

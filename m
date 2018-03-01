From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ccache: 3.3.5 -> 3.4.1
Date: Thu, 01 Mar 2018 14:19:59 +0000
Message-ID: <36110.c369605753@nixpkgs.nixlore.dev>
In-Reply-To: <36110@nixpkgs.nixlore.dev>
References: <36110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36110#issuecomment-369605753
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36110&attempt_id=2ae4e114-3aff-44b0-bc37-82ef337dd258)

Partial log (click to expand)
```
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/55vjxjkqfw5bwbv9bc93hcj8cg9vh03s-ccache-3.4.1/bin
patching script interpreter paths in /nix/store/55vjxjkqfw5bwbv9bc93hcj8cg9vh03s-ccache-3.4.1
checking for references to /build in /nix/store/55vjxjkqfw5bwbv9bc93hcj8cg9vh03s-ccache-3.4.1...
shrinking RPATHs of ELF executables and libraries in /nix/store/a9h6b69m80295lra5jwj2iz0z8a0amfx-ccache-3.4.1-man
gzipping man pages under /nix/store/a9h6b69m80295lra5jwj2iz0z8a0amfx-ccache-3.4.1-man/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/a9h6b69m80295lra5jwj2iz0z8a0amfx-ccache-3.4.1-man
checking for references to /build in /nix/store/a9h6b69m80295lra5jwj2iz0z8a0amfx-ccache-3.4.1-man...
/nix/store/55vjxjkqfw5bwbv9bc93hcj8cg9vh03s-ccache-3.4.1
```

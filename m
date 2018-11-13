From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wl-clipboard: init at 1.0.0
Date: Tue, 13 Nov 2018 15:35:42 +0000
Message-ID: <50314.c438309809@nixpkgs.nixlore.dev>
In-Reply-To: <50314@nixpkgs.nixlore.dev>
References: <50314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50314#issuecomment-438309809
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50314&attempt_id=f28c335e-be2a-4cda-a11e-cb75d4d32c3b)

Attempted: wl-clipboard

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/1n0h9g97jnkdhv823jq2jp63sqw3gbdx-wl-clipboard-1.0.0
shrinking /nix/store/1n0h9g97jnkdhv823jq2jp63sqw3gbdx-wl-clipboard-1.0.0/bin/wl-paste
shrinking /nix/store/1n0h9g97jnkdhv823jq2jp63sqw3gbdx-wl-clipboard-1.0.0/bin/wl-copy
gzipping man pages under /nix/store/1n0h9g97jnkdhv823jq2jp63sqw3gbdx-wl-clipboard-1.0.0/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1n0h9g97jnkdhv823jq2jp63sqw3gbdx-wl-clipboard-1.0.0/bin
patching script interpreter paths in /nix/store/1n0h9g97jnkdhv823jq2jp63sqw3gbdx-wl-clipboard-1.0.0
checking for references to /build in /nix/store/1n0h9g97jnkdhv823jq2jp63sqw3gbdx-wl-clipboard-1.0.0...
/nix/store/1n0h9g97jnkdhv823jq2jp63sqw3gbdx-wl-clipboard-1.0.0
```

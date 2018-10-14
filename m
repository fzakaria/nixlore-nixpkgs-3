From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update Monero for upcoming hard fork
Date: Sun, 14 Oct 2018 01:46:39 +0000
Message-ID: <48301.c429589393@nixpkgs.nixlore.dev>
In-Reply-To: <48301@nixpkgs.nixlore.dev>
References: <48301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48301#issuecomment-429589393
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48301&attempt_id=d22b323d-db0c-4bf4-af57-0fad261ed945)

Attempted: monero-gui

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/9xqkskfq6q1wqlcyrpxcfdl58yrm350k-monero-gui-0.13.0.2
shrinking /nix/store/9xqkskfq6q1wqlcyrpxcfdl58yrm350k-monero-gui-0.13.0.2/bin/monero-wallet-gui
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9xqkskfq6q1wqlcyrpxcfdl58yrm350k-monero-gui-0.13.0.2/bin
patching script interpreter paths in /nix/store/9xqkskfq6q1wqlcyrpxcfdl58yrm350k-monero-gui-0.13.0.2
checking for references to /build in /nix/store/9xqkskfq6q1wqlcyrpxcfdl58yrm350k-monero-gui-0.13.0.2...
postPatchMkspecs
postPatchMkspecs
postPatchMkspecs
/nix/store/9xqkskfq6q1wqlcyrpxcfdl58yrm350k-monero-gui-0.13.0.2
```

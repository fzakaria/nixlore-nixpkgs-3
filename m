From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update Monero for upcoming hard fork [fix]
Date: Wed, 17 Oct 2018 17:08:13 +0000
Message-ID: <48634.c430710555@nixpkgs.nixlore.dev>
In-Reply-To: <48634@nixpkgs.nixlore.dev>
References: <48634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48634#issuecomment-430710555
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48634&attempt_id=4a6b9a24-d796-4b1a-b4ae-cb7fee82cd7d)

Attempted: monero-gui

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/0kj7898rbw1c6pxf6m3cbcjqq1jjbr3p-monero-gui-0.13.0.3
shrinking /nix/store/0kj7898rbw1c6pxf6m3cbcjqq1jjbr3p-monero-gui-0.13.0.3/bin/monero-wallet-gui
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0kj7898rbw1c6pxf6m3cbcjqq1jjbr3p-monero-gui-0.13.0.3/bin
patching script interpreter paths in /nix/store/0kj7898rbw1c6pxf6m3cbcjqq1jjbr3p-monero-gui-0.13.0.3
checking for references to /build in /nix/store/0kj7898rbw1c6pxf6m3cbcjqq1jjbr3p-monero-gui-0.13.0.3...
postPatchMkspecs
postPatchMkspecs
postPatchMkspecs
/nix/store/0kj7898rbw1c6pxf6m3cbcjqq1jjbr3p-monero-gui-0.13.0.3
```

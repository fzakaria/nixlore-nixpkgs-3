From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update Monero for upcoming hard fork [fix]
Date: Wed, 17 Oct 2018 17:51:19 +0000
Message-ID: <48634.c430725006@nixpkgs.nixlore.dev>
In-Reply-To: <48634@nixpkgs.nixlore.dev>
References: <48634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48634#issuecomment-430725006
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48634&attempt_id=a79bfd84-336f-4c52-bb65-b96e72495efd)

Attempted: monero, monero-gui

Partial log (click to expand)
```
shrinking /nix/store/0kj7898rbw1c6pxf6m3cbcjqq1jjbr3p-monero-gui-0.13.0.3/bin/monero-wallet-gui
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0kj7898rbw1c6pxf6m3cbcjqq1jjbr3p-monero-gui-0.13.0.3/bin
patching script interpreter paths in /nix/store/0kj7898rbw1c6pxf6m3cbcjqq1jjbr3p-monero-gui-0.13.0.3
checking for references to /build in /nix/store/0kj7898rbw1c6pxf6m3cbcjqq1jjbr3p-monero-gui-0.13.0.3...
postPatchMkspecs
postPatchMkspecs
postPatchMkspecs
/nix/store/8c4ar191mampv6v2i1a5q123h8n5pxlc-monero-0.13.0.3
/nix/store/0kj7898rbw1c6pxf6m3cbcjqq1jjbr3p-monero-gui-0.13.0.3
```

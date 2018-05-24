From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdfgrep: 2.1.0 -> 2.1.1
Date: Thu, 24 May 2018 20:00:31 +0000
Message-ID: <41048.c391840567@nixpkgs.nixlore.dev>
In-Reply-To: <41048@nixpkgs.nixlore.dev>
References: <41048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41048#issuecomment-391840567
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41048&attempt_id=38e1efa6-06af-408a-bd87-8c420a90d810)

Attempted: pdfgrep

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/w4aq1w605mxamd6xg4y2pzqv2clbsxw4-pdfgrep-2.1.1
shrinking /nix/store/w4aq1w605mxamd6xg4y2pzqv2clbsxw4-pdfgrep-2.1.1/bin/pdfgrep
gzipping man pages under /nix/store/w4aq1w605mxamd6xg4y2pzqv2clbsxw4-pdfgrep-2.1.1/share/man/
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/w4aq1w605mxamd6xg4y2pzqv2clbsxw4-pdfgrep-2.1.1/bin
patching script interpreter paths in /nix/store/w4aq1w605mxamd6xg4y2pzqv2clbsxw4-pdfgrep-2.1.1
checking for references to /build in /nix/store/w4aq1w605mxamd6xg4y2pzqv2clbsxw4-pdfgrep-2.1.1...
/nix/store/w4aq1w605mxamd6xg4y2pzqv2clbsxw4-pdfgrep-2.1.1
```

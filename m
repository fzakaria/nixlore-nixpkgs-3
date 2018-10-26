From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.imageio: 1.6 -> 2.4.1
Date: Fri, 26 Oct 2018 11:49:32 +0000
Message-ID: <49147.c433381964@nixpkgs.nixlore.dev>
In-Reply-To: <49147@nixpkgs.nixlore.dev>
References: <49147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49147#issuecomment-433381964
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49147&attempt_id=e58e23ad-f731-4d52-b0af-3307b09b8b10)

Attempted: python36Packages.imageio

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/sfnlxf8bk5m15pzd1qhy5zvhzcd0wbk2-python3.6-imageio-2.4.1
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/sfnlxf8bk5m15pzd1qhy5zvhzcd0wbk2-python3.6-imageio-2.4.1/lib  /nix/store/sfnlxf8bk5m15pzd1qhy5zvhzcd0wbk2-python3.6-imageio-2.4.1/bin
patching script interpreter paths in /nix/store/sfnlxf8bk5m15pzd1qhy5zvhzcd0wbk2-python3.6-imageio-2.4.1
checking for references to /build in /nix/store/sfnlxf8bk5m15pzd1qhy5zvhzcd0wbk2-python3.6-imageio-2.4.1...
wrapping `/nix/store/sfnlxf8bk5m15pzd1qhy5zvhzcd0wbk2-python3.6-imageio-2.4.1/bin/imageio_download_bin'...
wrapping `/nix/store/sfnlxf8bk5m15pzd1qhy5zvhzcd0wbk2-python3.6-imageio-2.4.1/bin/imageio_remove_bin'...
pytestcachePhase
/nix/store/sfnlxf8bk5m15pzd1qhy5zvhzcd0wbk2-python3.6-imageio-2.4.1
```

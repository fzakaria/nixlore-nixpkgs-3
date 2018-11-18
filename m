From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.Nuitka: 0.6.0.4 -> 0.6.0.6
Date: Sun, 18 Nov 2018 22:27:28 +0000
Message-ID: <50633.c439731655@nixpkgs.nixlore.dev>
In-Reply-To: <50633@nixpkgs.nixlore.dev>
References: <50633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50633#issuecomment-439731655
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50633&attempt_id=e42f51a2-7bbc-4df4-a1b5-24cd786f56e4)

Attempted: python36Packages.Nuitka

Partial log (click to expand)
```
Successfully installed Nuitka-0.6.0.6
/build/Nuitka-0.6.0.6
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/9vzwdlh3q422idfjpm9s8vlnbk19q85m-python3.6-Nuitka-0.6.0.6
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9vzwdlh3q422idfjpm9s8vlnbk19q85m-python3.6-Nuitka-0.6.0.6/lib  /nix/store/9vzwdlh3q422idfjpm9s8vlnbk19q85m-python3.6-Nuitka-0.6.0.6/bin
patching script interpreter paths in /nix/store/9vzwdlh3q422idfjpm9s8vlnbk19q85m-python3.6-Nuitka-0.6.0.6
checking for references to /build in /nix/store/9vzwdlh3q422idfjpm9s8vlnbk19q85m-python3.6-Nuitka-0.6.0.6...
wrapping `/nix/store/9vzwdlh3q422idfjpm9s8vlnbk19q85m-python3.6-Nuitka-0.6.0.6/bin/nuitka3-run'...
wrapping `/nix/store/9vzwdlh3q422idfjpm9s8vlnbk19q85m-python3.6-Nuitka-0.6.0.6/bin/nuitka3'...
```

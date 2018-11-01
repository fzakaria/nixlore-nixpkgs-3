From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.trueskill: init at 0.4.5
Date: Thu, 01 Nov 2018 09:56:42 +0000
Message-ID: <49342.c434990594@nixpkgs.nixlore.dev>
In-Reply-To: <49342@nixpkgs.nixlore.dev>
References: <49342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49342#issuecomment-434990594
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49342&attempt_id=4a0f4c49-21db-47f7-9e3e-d52fce2d76c4)

Attempted: python2.pkgs.trueskill, python3.pkgs.trueskill

Partial log (click to expand)
```
Successfully installed trueskill-0.4.5
/build/trueskill-0.4.5
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/qyaam86rlhap6mbvpnx4ind8awag2ym0-python3.6-trueskill-0.4.5
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qyaam86rlhap6mbvpnx4ind8awag2ym0-python3.6-trueskill-0.4.5/lib
patching script interpreter paths in /nix/store/qyaam86rlhap6mbvpnx4ind8awag2ym0-python3.6-trueskill-0.4.5
checking for references to /build in /nix/store/qyaam86rlhap6mbvpnx4ind8awag2ym0-python3.6-trueskill-0.4.5...
/nix/store/mx99jj45x4ph2cvalzx80hp3l0qrlyna-python2.7-trueskill-0.4.5
/nix/store/qyaam86rlhap6mbvpnx4ind8awag2ym0-python3.6-trueskill-0.4.5
```

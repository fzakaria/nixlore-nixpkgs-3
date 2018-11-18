From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.uranium: 3.4.1 -> 3.5.1
Date: Sun, 18 Nov 2018 20:44:40 +0000
Message-ID: <50584.c439724324@nixpkgs.nixlore.dev>
In-Reply-To: <50584@nixpkgs.nixlore.dev>
References: <50584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50584#issuecomment-439724324
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50584&attempt_id=dd5539b1-b072-4201-8f4a-0fe33be1ed68)

Attempted: cura

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/a2xg8nlc8b61xdf01w5qhhvrqm9jfbx8-cura-3.4.1
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/a2xg8nlc8b61xdf01w5qhhvrqm9jfbx8-cura-3.4.1/lib  /nix/store/a2xg8nlc8b61xdf01w5qhhvrqm9jfbx8-cura-3.4.1/bin
patching script interpreter paths in /nix/store/a2xg8nlc8b61xdf01w5qhhvrqm9jfbx8-cura-3.4.1
/nix/store/a2xg8nlc8b61xdf01w5qhhvrqm9jfbx8-cura-3.4.1/bin/cura: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/bwfygfcdvis9wd1c1v51xwnwhw1hx0a0-python3-3.6.6/bin/python3"
checking for references to /build in /nix/store/a2xg8nlc8b61xdf01w5qhhvrqm9jfbx8-cura-3.4.1...
wrapping `/nix/store/a2xg8nlc8b61xdf01w5qhhvrqm9jfbx8-cura-3.4.1/bin/cura'...
postPatchMkspecs
postPatchMkspecs
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pantheon: init at 5.0
Date: Mon, 05 Nov 2018 14:17:26 +0000
Message-ID: <48637.c435890824@nixpkgs.nixlore.dev>
In-Reply-To: <48637@nixpkgs.nixlore.dev>
References: <48637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48637#issuecomment-435890824
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48637&attempt_id=7f8dc051-3688-47b6-a313-c4b98de539a1)

Attempted: faba-icon-theme

Partial log (click to expand)
```
Installing subdir /build/source/Faba to /nix/store/ijgbj49i5mk0vcj08xaaj6s0whrnqfiz-faba-icon-theme-4.3/share/icons/Faba
Running custom install script '/build/source/meson/post_install.py'
glibPreFixupPhase
hicolorPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ijgbj49i5mk0vcj08xaaj6s0whrnqfiz-faba-icon-theme-4.3
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/ijgbj49i5mk0vcj08xaaj6s0whrnqfiz-faba-icon-theme-4.3
checking for references to /build in /nix/store/ijgbj49i5mk0vcj08xaaj6s0whrnqfiz-faba-icon-theme-4.3...
/nix/store/ijgbj49i5mk0vcj08xaaj6s0whrnqfiz-faba-icon-theme-4.3
```

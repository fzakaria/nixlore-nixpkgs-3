From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pantheon: init at 5.0
Date: Fri, 26 Oct 2018 20:19:47 +0000
Message-ID: <48637.c433531555@nixpkgs.nixlore.dev>
In-Reply-To: <48637@nixpkgs.nixlore.dev>
References: <48637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48637#issuecomment-433531555
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48637&attempt_id=febfde10-4a84-45ae-a9a0-f22f2cbb0d7b)

Attempted: faba-icon-theme

Partial log (click to expand)
```
Installing subdir /build/source/Faba to /nix/store/4sw19mh3rvq3m3irkv8y2pzjm7dyp5sc-faba-icon-theme-4.3/share/icons/Faba
Running custom install script '/build/source/meson/post_install.py'
glibPreFixupPhase
hicolorPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/4sw19mh3rvq3m3irkv8y2pzjm7dyp5sc-faba-icon-theme-4.3
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/4sw19mh3rvq3m3irkv8y2pzjm7dyp5sc-faba-icon-theme-4.3
checking for references to /build in /nix/store/4sw19mh3rvq3m3irkv8y2pzjm7dyp5sc-faba-icon-theme-4.3...
/nix/store/4sw19mh3rvq3m3irkv8y2pzjm7dyp5sc-faba-icon-theme-4.3
```

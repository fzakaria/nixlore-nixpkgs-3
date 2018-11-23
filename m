From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix/bitwig
Date: Fri, 23 Nov 2018 08:14:44 +0000
Message-ID: <50652.c441176398@nixpkgs.nixlore.dev>
In-Reply-To: <50652@nixpkgs.nixlore.dev>
References: <50652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50652#issuecomment-441176398
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50652&attempt_id=ab86b222-98b8-481c-8958-dcf45f901a4c)

Attempted: libxkbcommon_7

Partial log (click to expand)
```
strip is /nix/store/rpbg8gmqxhz8g61p1plz5d2srs84pvmv-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/j05b921ffixzc1srlg46y88aan1xhxji-libxkbcommon-0.7.2/lib
patching script interpreter paths in /nix/store/j05b921ffixzc1srlg46y88aan1xhxji-libxkbcommon-0.7.2
checking for references to /build in /nix/store/j05b921ffixzc1srlg46y88aan1xhxji-libxkbcommon-0.7.2...
shrinking RPATHs of ELF executables and libraries in /nix/store/l8hr1b0671rwlfkm65qm6rlfsq23adx6-libxkbcommon-0.7.2-dev
strip is /nix/store/rpbg8gmqxhz8g61p1plz5d2srs84pvmv-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/l8hr1b0671rwlfkm65qm6rlfsq23adx6-libxkbcommon-0.7.2-dev/lib
patching script interpreter paths in /nix/store/l8hr1b0671rwlfkm65qm6rlfsq23adx6-libxkbcommon-0.7.2-dev
checking for references to /build in /nix/store/l8hr1b0671rwlfkm65qm6rlfsq23adx6-libxkbcommon-0.7.2-dev...
/nix/store/j05b921ffixzc1srlg46y88aan1xhxji-libxkbcommon-0.7.2
```

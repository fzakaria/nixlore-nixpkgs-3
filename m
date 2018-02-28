From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] newt: 0.52.15 -> 0.52.20
Date: Wed, 28 Feb 2018 07:44:25 +0000
Message-ID: <35919.c369149187@nixpkgs.nixlore.dev>
In-Reply-To: <35919@nixpkgs.nixlore.dev>
References: <35919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35919#issuecomment-369149187
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35919&attempt_id=d192c876-a4fe-4d61-9709-95c93b95d185)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/gr9m5xws3ynxf9klyj7rj8xin9kmjag2-newt-0.52.20
shrinking /nix/store/gr9m5xws3ynxf9klyj7rj8xin9kmjag2-newt-0.52.20/bin/whiptail
shrinking /nix/store/gr9m5xws3ynxf9klyj7rj8xin9kmjag2-newt-0.52.20/lib/libnewt.so.0.52.20
gzipping man pages under /nix/store/gr9m5xws3ynxf9klyj7rj8xin9kmjag2-newt-0.52.20/share/man/
strip is /nix/store/viv0il4zpdqj4p7yamwbmn2k9pb8dcnv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/gr9m5xws3ynxf9klyj7rj8xin9kmjag2-newt-0.52.20/lib  /nix/store/gr9m5xws3ynxf9klyj7rj8xin9kmjag2-newt-0.52.20/bin
patching script interpreter paths in /nix/store/gr9m5xws3ynxf9klyj7rj8xin9kmjag2-newt-0.52.20
checking for references to /build in /nix/store/gr9m5xws3ynxf9klyj7rj8xin9kmjag2-newt-0.52.20...
/nix/store/gr9m5xws3ynxf9klyj7rj8xin9kmjag2-newt-0.52.20
```

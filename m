From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keynav: 0.20150730.0 -> 0.20180821.0
Date: Sun, 25 Nov 2018 15:19:02 +0000
Message-ID: <51024.c441447977@nixpkgs.nixlore.dev>
In-Reply-To: <51024@nixpkgs.nixlore.dev>
References: <51024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51024#issuecomment-441447977
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51024&attempt_id=58ceed3a-f858-4b3d-a1f5-e2f238e2a987)

Attempted: keynav

Partial log (click to expand)
```
installing
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/rhiyfipl31lzwm3189a0awir88bf6wcp-keynav-0.20180821.0
shrinking /nix/store/rhiyfipl31lzwm3189a0awir88bf6wcp-keynav-0.20180821.0/bin/keynav
strip is /nix/store/rpbg8gmqxhz8g61p1plz5d2srs84pvmv-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rhiyfipl31lzwm3189a0awir88bf6wcp-keynav-0.20180821.0/bin
patching script interpreter paths in /nix/store/rhiyfipl31lzwm3189a0awir88bf6wcp-keynav-0.20180821.0
checking for references to /build in /nix/store/rhiyfipl31lzwm3189a0awir88bf6wcp-keynav-0.20180821.0...
/nix/store/rhiyfipl31lzwm3189a0awir88bf6wcp-keynav-0.20180821.0
```

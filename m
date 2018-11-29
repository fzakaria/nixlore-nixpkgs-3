From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qbittorrent: 4.1.3 -> 4.1.4
Date: Thu, 29 Nov 2018 20:09:15 +0000
Message-ID: <51242.c442975842@nixpkgs.nixlore.dev>
In-Reply-To: <51242@nixpkgs.nixlore.dev>
References: <51242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51242#issuecomment-442975842
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51242&attempt_id=0ea5c5f0-5c2f-48e9-955f-92c3d1022341)

Attempted: qbittorrent

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/glpv5ha425layypmcgas036h361q17fw-qbittorrent-4.1.4
shrinking /nix/store/glpv5ha425layypmcgas036h361q17fw-qbittorrent-4.1.4/bin/qbittorrent
gzipping man pages under /nix/store/glpv5ha425layypmcgas036h361q17fw-qbittorrent-4.1.4/share/man/
strip is /nix/store/qjrnv0qw44bw1hc23zhfh26xd1c25dfs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/glpv5ha425layypmcgas036h361q17fw-qbittorrent-4.1.4/bin
patching script interpreter paths in /nix/store/glpv5ha425layypmcgas036h361q17fw-qbittorrent-4.1.4
checking for references to /build in /nix/store/glpv5ha425layypmcgas036h361q17fw-qbittorrent-4.1.4...
postPatchMkspecs
/nix/store/glpv5ha425layypmcgas036h361q17fw-qbittorrent-4.1.4
```

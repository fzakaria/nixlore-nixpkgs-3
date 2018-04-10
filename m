From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] restic-rest-server: init at 0.9.7
Date: Tue, 10 Apr 2018 09:34:57 +0000
Message-ID: <38677.c380037080@nixpkgs.nixlore.dev>
In-Reply-To: <38677@nixpkgs.nixlore.dev>
References: <38677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38677#issuecomment-380037080
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38677&attempt_id=1b7deb00-9b3e-4fef-a9cd-9798ebf8dc96)

Attempted: restic-rest-server

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/xnxyaizcsj7k71y1lp1i0njncjnfdl1k-restic-rest-server-0.9.7-bin
shrinking /nix/store/xnxyaizcsj7k71y1lp1i0njncjnfdl1k-restic-rest-server-0.9.7-bin/bin/rest-server
cannot find section .dynamic
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/xnxyaizcsj7k71y1lp1i0njncjnfdl1k-restic-rest-server-0.9.7-bin/bin
patching script interpreter paths in /nix/store/xnxyaizcsj7k71y1lp1i0njncjnfdl1k-restic-rest-server-0.9.7-bin
checking for references to /build in /nix/store/xnxyaizcsj7k71y1lp1i0njncjnfdl1k-restic-rest-server-0.9.7-bin...
cannot find section .dynamic
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
/nix/store/xnxyaizcsj7k71y1lp1i0njncjnfdl1k-restic-rest-server-0.9.7-bin
```

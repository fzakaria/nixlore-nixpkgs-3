From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnused: 4.4 -> 4.5
Date: Mon, 02 Apr 2018 14:30:43 +0000
Message-ID: <38332.c377941800@nixpkgs.nixlore.dev>
In-Reply-To: <38332@nixpkgs.nixlore.dev>
References: <38332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38332#issuecomment-377941800
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38332&attempt_id=71fc3966-5952-485d-9276-9eba9b47d9e5)

Attempted: gnused

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/px3m54v6n13c0j17wdx5w9s780wqxn2r-gnused-4.5
shrinking /nix/store/px3m54v6n13c0j17wdx5w9s780wqxn2r-gnused-4.5/bin/sed
gzipping man pages under /nix/store/px3m54v6n13c0j17wdx5w9s780wqxn2r-gnused-4.5/share/man/
strip is /nix/store/gfgczbs0cy0blibb0acv39cayq7qbplg-bootstrap-tools/bin/strip
stripping (with command strip and flags -S) in /nix/store/px3m54v6n13c0j17wdx5w9s780wqxn2r-gnused-4.5/bin
checking for references to /build in /nix/store/px3m54v6n13c0j17wdx5w9s780wqxn2r-gnused-4.5...
shrinking RPATHs of ELF executables and libraries in /nix/store/sldjbsims58kvjx1xi9ymb3fyxpdvrbi-gnused-4.5-info
strip is /nix/store/gfgczbs0cy0blibb0acv39cayq7qbplg-bootstrap-tools/bin/strip
checking for references to /build in /nix/store/sldjbsims58kvjx1xi9ymb3fyxpdvrbi-gnused-4.5-info...
/nix/store/px3m54v6n13c0j17wdx5w9s780wqxn2r-gnused-4.5
```

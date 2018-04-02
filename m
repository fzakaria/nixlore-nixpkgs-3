From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnused: 4.4 -> 4.5
Date: Mon, 02 Apr 2018 14:29:09 +0000
Message-ID: <38332.c377941455@nixpkgs.nixlore.dev>
In-Reply-To: <38332@nixpkgs.nixlore.dev>
References: <38332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38332#issuecomment-377941455
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38332&attempt_id=3ec58f9d-bc5e-433e-8912-7a09406cba4b)

Attempted: gnused

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/53lpw050kk8skgnfd5map0sppdqhnn17-gnused-4.5
shrinking /nix/store/53lpw050kk8skgnfd5map0sppdqhnn17-gnused-4.5/bin/sed
gzipping man pages under /nix/store/53lpw050kk8skgnfd5map0sppdqhnn17-gnused-4.5/share/man/
strip is /nix/store/d1prcspbh2qsviipvnaxizcj8l3g7fpw-bootstrap-tools/bin/strip
stripping (with command strip and flags -S) in /nix/store/53lpw050kk8skgnfd5map0sppdqhnn17-gnused-4.5/bin
checking for references to /tmp/nix-build-gnused-4.5.drv-0 in /nix/store/53lpw050kk8skgnfd5map0sppdqhnn17-gnused-4.5...
shrinking RPATHs of ELF executables and libraries in /nix/store/xmwahpy61swil6qip06zfrrqlg18g5rx-gnused-4.5-info
strip is /nix/store/d1prcspbh2qsviipvnaxizcj8l3g7fpw-bootstrap-tools/bin/strip
checking for references to /tmp/nix-build-gnused-4.5.drv-0 in /nix/store/xmwahpy61swil6qip06zfrrqlg18g5rx-gnused-4.5-info...
```

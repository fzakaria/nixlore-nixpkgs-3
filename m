From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.smart_open: fix build, 1.5.6 -> 1.5.7
Date: Fri, 30 Mar 2018 21:24:53 +0000
Message-ID: <38151.c377626722@nixpkgs.nixlore.dev>
In-Reply-To: <38151@nixpkgs.nixlore.dev>
References: <38151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38151#issuecomment-377626722
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38151&attempt_id=ce8cca09-1349-4cd2-b1b1-333bbce9787c)

Attempted: python27Packages.smart_open, python36Packages.smart_open

Partial log (click to expand)
```
Successfully installed smart-open-1.5.7
/tmp/nix-build-python3.6-smart_open-1.5.7.drv-0/smart_open-1.5.7
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/mygxx8fz0ialbna001ffv3gxg3g0wlk5-python3.6-smart_open-1.5.7
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/mygxx8fz0ialbna001ffv3gxg3g0wlk5-python3.6-smart_open-1.5.7/lib
patching script interpreter paths in /nix/store/mygxx8fz0ialbna001ffv3gxg3g0wlk5-python3.6-smart_open-1.5.7
checking for references to /tmp/nix-build-python3.6-smart_open-1.5.7.drv-0 in /nix/store/mygxx8fz0ialbna001ffv3gxg3g0wlk5-python3.6-smart_open-1.5.7...
/nix/store/5wz8wj6kaidw9iyxm2c66xriaz8cm6nl-python2.7-smart_open-1.5.7
/nix/store/mygxx8fz0ialbna001ffv3gxg3g0wlk5-python3.6-smart_open-1.5.7
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.sysdig: 0.20.0 -> 0.21.0
Date: Sun, 01 Apr 2018 05:03:21 +0000
Message-ID: <38281.c377750579@nixpkgs.nixlore.dev>
In-Reply-To: <38281@nixpkgs.nixlore.dev>
References: <38281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38281#issuecomment-377750579
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38281&attempt_id=b3929485-a93b-458e-9c19-4685c51b2766)

Attempted: linuxPackages.sysdig

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/wskzsixpx2dcs068rbiiagama7p0935v-sysdig-0.21.0
shrinking /nix/store/wskzsixpx2dcs068rbiiagama7p0935v-sysdig-0.21.0/bin/sysdig
shrinking /nix/store/wskzsixpx2dcs068rbiiagama7p0935v-sysdig-0.21.0/bin/csysdig
gzipping man pages under /nix/store/wskzsixpx2dcs068rbiiagama7p0935v-sysdig-0.21.0/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/wskzsixpx2dcs068rbiiagama7p0935v-sysdig-0.21.0/lib  /nix/store/wskzsixpx2dcs068rbiiagama7p0935v-sysdig-0.21.0/bin
patching script interpreter paths in /nix/store/wskzsixpx2dcs068rbiiagama7p0935v-sysdig-0.21.0
/nix/store/wskzsixpx2dcs068rbiiagama7p0935v-sysdig-0.21.0/bin/sysdig-probe-loader: interpreter directive changed from "/bin/bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
checking for references to /tmp/nix-build-sysdig-0.21.0.drv-0 in /nix/store/wskzsixpx2dcs068rbiiagama7p0935v-sysdig-0.21.0...
/nix/store/wskzsixpx2dcs068rbiiagama7p0935v-sysdig-0.21.0
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xbps: init at 0.52
Date: Fri, 18 May 2018 17:55:21 +0000
Message-ID: <40730.c390284349@nixpkgs.nixlore.dev>
In-Reply-To: <40730@nixpkgs.nixlore.dev>
References: <40730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40730#issuecomment-390284349
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40730&attempt_id=f6ad2056-40fc-4627-bedd-a1fc989b6c8f)

Attempted: xbps

Partial log (click to expand)
```
shrinking /nix/store/i90anmxyaw84pz97d2gdsgw7sha4nsb0-xbps-0.52/bin/xbps-dgraph
shrinking /nix/store/i90anmxyaw84pz97d2gdsgw7sha4nsb0-xbps-0.52/bin/xbps-create
shrinking /nix/store/i90anmxyaw84pz97d2gdsgw7sha4nsb0-xbps-0.52/bin/xbps-alternatives
shrinking /nix/store/i90anmxyaw84pz97d2gdsgw7sha4nsb0-xbps-0.52/lib/libxbps.so.2.0.0
gzipping man pages under /nix/store/i90anmxyaw84pz97d2gdsgw7sha4nsb0-xbps-0.52/share/man/
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/i90anmxyaw84pz97d2gdsgw7sha4nsb0-xbps-0.52/lib  /nix/store/i90anmxyaw84pz97d2gdsgw7sha4nsb0-xbps-0.52/bin
patching script interpreter paths in /nix/store/i90anmxyaw84pz97d2gdsgw7sha4nsb0-xbps-0.52
checking for references to /build in /nix/store/i90anmxyaw84pz97d2gdsgw7sha4nsb0-xbps-0.52...
/nix/store/i90anmxyaw84pz97d2gdsgw7sha4nsb0-xbps-0.52
```

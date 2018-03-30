From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] idnkit: 1.0 -> 2.3
Date: Fri, 30 Mar 2018 00:45:47 +0000
Message-ID: <38092.c377414002@nixpkgs.nixlore.dev>
In-Reply-To: <38092@nixpkgs.nixlore.dev>
References: <38092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38092#issuecomment-377414002
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38092&attempt_id=7d8a72d2-6146-4e07-9d34-592df4000684)

Attempted: idnkit

Partial log (click to expand)
```
shrinking /nix/store/3qx5rzdi063xybybmf3355dd2iaadsk1-idnkit-2.3/bin/idncmp
shrinking /nix/store/3qx5rzdi063xybybmf3355dd2iaadsk1-idnkit-2.3/bin/idncheck
shrinking /nix/store/3qx5rzdi063xybybmf3355dd2iaadsk1-idnkit-2.3/lib/libidnkitlite.so.2.0.3
shrinking /nix/store/3qx5rzdi063xybybmf3355dd2iaadsk1-idnkit-2.3/lib/libidnkit.so.2.0.3
gzipping man pages under /nix/store/3qx5rzdi063xybybmf3355dd2iaadsk1-idnkit-2.3/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/3qx5rzdi063xybybmf3355dd2iaadsk1-idnkit-2.3/lib  /nix/store/3qx5rzdi063xybybmf3355dd2iaadsk1-idnkit-2.3/bin
patching script interpreter paths in /nix/store/3qx5rzdi063xybybmf3355dd2iaadsk1-idnkit-2.3
/nix/store/3qx5rzdi063xybybmf3355dd2iaadsk1-idnkit-2.3/bin/idnslookup2: interpreter directive changed from " /bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/3qx5rzdi063xybybmf3355dd2iaadsk1-idnkit-2.3...
```

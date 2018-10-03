From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libdap: 3.19.1 -> 3.20.0
Date: Wed, 03 Oct 2018 17:58:08 +0000
Message-ID: <47785.c426735228@nixpkgs.nixlore.dev>
In-Reply-To: <47785@nixpkgs.nixlore.dev>
References: <47785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47785#issuecomment-426735228
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47785&attempt_id=14c23546-80ae-41b9-8dc8-fba1f893534f)

Attempted: libdap

Partial log (click to expand)
```
shrinking /nix/store/fhgmjjiws27xnyaqz78qbj1m2kvb8w8q-libdap-3.20.0/lib/libdapclient.so.6.1.8
shrinking /nix/store/fhgmjjiws27xnyaqz78qbj1m2kvb8w8q-libdap-3.20.0/lib/libdapserver.so.7.6.8
gzipping man pages under /nix/store/fhgmjjiws27xnyaqz78qbj1m2kvb8w8q-libdap-3.20.0/share/man/
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fhgmjjiws27xnyaqz78qbj1m2kvb8w8q-libdap-3.20.0/lib  /nix/store/fhgmjjiws27xnyaqz78qbj1m2kvb8w8q-libdap-3.20.0/bin
patching script interpreter paths in /nix/store/fhgmjjiws27xnyaqz78qbj1m2kvb8w8q-libdap-3.20.0
/nix/store/fhgmjjiws27xnyaqz78qbj1m2kvb8w8q-libdap-3.20.0/bin/dap-config: interpreter directive changed from " /bin/sh" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/sh"
/nix/store/fhgmjjiws27xnyaqz78qbj1m2kvb8w8q-libdap-3.20.0/bin/dap-config-pkgconfig: interpreter directive changed from " /bin/sh" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/fhgmjjiws27xnyaqz78qbj1m2kvb8w8q-libdap-3.20.0...
/nix/store/fhgmjjiws27xnyaqz78qbj1m2kvb8w8q-libdap-3.20.0
```

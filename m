From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] seafile-client: 6.1.8 -> 6.2.1
Date: Fri, 06 Jul 2018 14:32:59 +0000
Message-ID: <43106.c403052050@nixpkgs.nixlore.dev>
In-Reply-To: <43106@nixpkgs.nixlore.dev>
References: <43106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43106#issuecomment-403052050
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43106&attempt_id=40416993-cee1-484d-81b7-4e128f35bee4)

Attempted: libsearpc, seafile-client, seafile-shared

Partial log (click to expand)
```
shrinking /nix/store/lf8ij0hhm0mlsc7zjx3q8cp0zdrq7yb6-seafile-client-6.2.1/bin/.seafile-applet-wrapped
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/lf8ij0hhm0mlsc7zjx3q8cp0zdrq7yb6-seafile-client-6.2.1/bin
patching script interpreter paths in /nix/store/lf8ij0hhm0mlsc7zjx3q8cp0zdrq7yb6-seafile-client-6.2.1
checking for references to /build in /nix/store/lf8ij0hhm0mlsc7zjx3q8cp0zdrq7yb6-seafile-client-6.2.1...
postPatchMkspecs
postPatchMkspecs
/nix/store/c58aysm2d588mh075k6i0dma637q0hhg-libsearpc-3.0.8
/nix/store/lf8ij0hhm0mlsc7zjx3q8cp0zdrq7yb6-seafile-client-6.2.1
/nix/store/6f8dayzvzg1g4vhb7cdcbbg2qy9hfn72-seafile-shared-6.2.1
```

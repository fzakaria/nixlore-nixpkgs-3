From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] powershell: 6.1.0 -> 6.1.1
Date: Sun, 18 Nov 2018 23:42:03 +0000
Message-ID: <50644.c439736883@nixpkgs.nixlore.dev>
In-Reply-To: <50644@nixpkgs.nixlore.dev>
References: <50644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50644#issuecomment-439736883
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50644&attempt_id=18acd87c-ffcc-4d4e-9ee5-8b1d02b8186b)

Attempted: powershell

Partial log (click to expand)
```
  libstdc++.so.6 -> found: /nix/store/3v5r7fkrbkw2qajadvjbf6p6qriz9p1i-gcc-7.3.0-lib/lib/libstdc++.so.6
setting RPATH to: /nix/store/3v5r7fkrbkw2qajadvjbf6p6qriz9p1i-gcc-7.3.0-lib/lib
searching for dependencies of /nix/store/5hiw063fj191w7phrh4j46l4dzkpdmw8-powershell-6.1.1/share/powershell/libhostfxr.so
  libstdc++.so.6 -> found: /nix/store/3v5r7fkrbkw2qajadvjbf6p6qriz9p1i-gcc-7.3.0-lib/lib/libstdc++.so.6
setting RPATH to: /nix/store/3v5r7fkrbkw2qajadvjbf6p6qriz9p1i-gcc-7.3.0-lib/lib
searching for dependencies of /nix/store/5hiw063fj191w7phrh4j46l4dzkpdmw8-powershell-6.1.1/share/powershell/libsos.so
  libmscordaccore.so -> found: /nix/store/5hiw063fj191w7phrh4j46l4dzkpdmw8-powershell-6.1.1/share/powershell/libmscordaccore.so
  libstdc++.so.6 -> found: /nix/store/3v5r7fkrbkw2qajadvjbf6p6qriz9p1i-gcc-7.3.0-lib/lib/libstdc++.so.6
setting RPATH to: /nix/store/5hiw063fj191w7phrh4j46l4dzkpdmw8-powershell-6.1.1/share/powershell:/nix/store/3v5r7fkrbkw2qajadvjbf6p6qriz9p1i-gcc-7.3.0-lib/lib
/nix/store/5hiw063fj191w7phrh4j46l4dzkpdmw8-powershell-6.1.1
```

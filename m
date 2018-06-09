From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spice: 0.13.3 -> 0.14.0
Date: Sat, 09 Jun 2018 07:21:22 +0000
Message-ID: <37813.c395947229@nixpkgs.nixlore.dev>
In-Reply-To: <37813@nixpkgs.nixlore.dev>
References: <37813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37813#issuecomment-395947229
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37813&attempt_id=8321b686-a441-41cd-a8cc-a8cf8423c83b)

Attempted: spice

Partial log (click to expand)
```
make[2]: Leaving directory '/build/spice-0.14.0'
make[1]: Leaving directory '/build/spice-0.14.0'
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/jisla2rns5cnpnaw6lb3zjgv3j0v263l-spice-0.14.0
shrinking /nix/store/jisla2rns5cnpnaw6lb3zjgv3j0v263l-spice-0.14.0/lib/libspice-server.so.1.12.4
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jisla2rns5cnpnaw6lb3zjgv3j0v263l-spice-0.14.0/lib
patching script interpreter paths in /nix/store/jisla2rns5cnpnaw6lb3zjgv3j0v263l-spice-0.14.0
checking for references to /build in /nix/store/jisla2rns5cnpnaw6lb3zjgv3j0v263l-spice-0.14.0...
```
